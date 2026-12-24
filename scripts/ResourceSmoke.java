// Headless 26.3 client test. Run via scripts/check_resources.py --prism <PrismLauncher root>.
import java.nio.file.*;
import java.util.*;
import net.minecraft.SharedConstants;
import net.minecraft.client.ClientBootstrap;
import net.minecraft.client.model.geom.EntityModelSet;
import net.minecraft.client.renderer.item.*;
import net.minecraft.client.renderer.texture.*;
import net.minecraft.client.renderer.texture.atlas.*;
import net.minecraft.client.resources.metadata.animation.AnimationMetadataSection;
import net.minecraft.client.resources.model.*;
import net.minecraft.client.resources.model.cuboid.*;
import net.minecraft.client.resources.model.sprite.*;
import net.minecraft.core.component.DataComponents;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.data.AtlasIds;
import net.minecraft.data.registries.VanillaRegistries;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.*;
import net.minecraft.server.Bootstrap;
import net.minecraft.server.packs.*;
import net.minecraft.server.packs.repository.*;
import net.minecraft.server.packs.resources.*;
import net.minecraft.util.RandomSource;
import net.minecraft.world.item.*;
import net.minecraft.world.item.component.CustomModelData;

class ResourceSmoke {
    private static PackLocationInfo info(String id) {
        return new PackLocationInfo(id, Component.literal(id), PackSource.DEFAULT, Optional.empty());
    }

    // SpriteLoader reads the GUI's graphics options. Use the same stitcher with no mipmaps or padding.
    private static SpriteLoader.Preparations stitch(ResourceManager manager, Identifier atlas) {
        var location = atlas.withPrefix("textures/atlas/").withSuffix(".png");
        var loader = SpriteResourceLoader.create(Set.of(AnimationMetadataSection.TYPE));
        var stitcher = new Stitcher<SpriteContents>(16384, 16384, 0, 0);
        for (var source : SpriteSourceList.load(manager, atlas).list(manager)) {
            stitcher.registerSprite(Objects.requireNonNull(source.get(loader), "Failed to load sprite"));
        }
        stitcher.stitch();
        int width = stitcher.getWidth(), height = stitcher.getHeight();
        var regions = new HashMap<Identifier, TextureAtlasSprite>();
        stitcher.gatherSprites((sprite, x, y, padding) -> regions.put(sprite.name(),
            new TextureAtlasSprite(location, sprite, width, height, x, y, padding) {}));
        return new SpriteLoader.Preparations(width, height, 0, regions.get(MissingTextureAtlasSprite.getLocation()),
            regions, java.util.concurrent.CompletableFuture.completedFuture(null));
    }

    private static void testStack(ItemStack stack, ItemModel baked, ItemModel.Unbaked expected,
                                  Map<Identifier, ResolvedModel> models) {
        var model = ((CuboidItemModelWrapper.Unbaked) expected).model();
        var texture = models.get(model).getTopTextureSlots().getMaterial("particle").sprite();
        for (var context : List.of(ItemDisplayContext.NONE, ItemDisplayContext.GUI, ItemDisplayContext.FIXED)) {
            var state = new ItemStackRenderState();
            baked.update(state, stack, null, context, null, null, 0);
            if (state.isEmpty()) throw new AssertionError("Empty " + model);
            var sprite = state.pickParticleMaterial(RandomSource.create(1L)).sprite().contents().name();
            if (!texture.equals(sprite) || sprite.equals(MissingTextureAtlasSprite.getLocation())) {
                throw new AssertionError(model + " expected " + texture + ", selected " + sprite);
            }
        }
    }

    public static void main(String[] args) throws Exception {
        SharedConstants.tryDetectVersion();
        Bootstrap.bootStrap();
        ClientBootstrap.bootstrap();
        BuiltInRegistries.DATA_COMPONENT_INITIALIZERS.build(VanillaRegistries.createWorldLookup())
            .forEach(pending -> pending.apply());
        var type = PackType.CLIENT_RESOURCES;
        var version = SharedConstants.getCurrentVersion().packVersion(type);
        var base = new VanillaPackResourcesBuilder().pushJarResources().exposeNamespace("minecraft")
            .build(info("vanilla")).fullResources();
        var supplier = new FilePackResources.FileResourcesSupplier(Path.of(args[0]));
        var info = info("barrelbot");
        var metadata = Pack.readPackMetadata(info, supplier, version, type);
        if (!metadata.compatibility().isCompatible()) throw new AssertionError("Pack is incompatible with " + version);
        var custom = supplier.openResources(info, metadata).findFirst().orElseThrow();
        try (var manager = new MultiPackResourceManager(type, List.of(base, custom))) {
            var items = new HashMap<Identifier, ClientItem>();
            var parsed = ClientItemInfoLoader.scheduleLoad(manager, Runnable::run).join().contents();
            var itemFiles = FileToIdConverter.json("items");
            itemFiles.listMatchingResources(manager).forEach((path, resource) -> {
                if (resource.source() == custom) {
                    var id = itemFiles.fileToId(path);
                    items.put(id, Objects.requireNonNull(parsed.get(id), "Could not parse " + id));
                }
            });
            if (items.isEmpty()) throw new AssertionError("No Barrelbot items loaded");

            var models = new HashMap<Identifier, UnbakedModel>();
            var modelFiles = FileToIdConverter.json("models");
            for (var entry : modelFiles.listMatchingResources(manager).entrySet()) {
                try (var stream = entry.getValue().openAsReader()) {
                    models.put(modelFiles.fileToId(entry.getKey()), CuboidModel.fromStream(stream));
                }
            }
            var discovery = new ModelDiscovery(models, MissingCuboidModel.missingModel());
            discovery.addSpecialModel(ItemModelGenerator.GENERATED_ITEM_MODEL_ID, new ItemModelGenerator());
            items.values().forEach(item -> discovery.addRoot(item.model()));
            var resolved = discovery.resolve();
            var blocks = stitch(manager, AtlasIds.BLOCKS);
            var sprites = stitch(manager, AtlasIds.ITEMS);
            for (var face : List.of("neutral", "happy", "short_circuited")) {
                var id = Identifier.parse("whimc:barrelbot/faces/" + face);
                if (!blocks.getSprite(id).isAnimated()) throw new AssertionError("No animation for " + id);
            }
            var materials = new MaterialBaker(blocks, sprites) {
                @Override public Material.Baked reportMissingReference(String slot, ModelDebugName model) {
                    throw new AssertionError(model.debugName() + " missing texture slot " + slot);
                }
                @Override public Material.Baked get(Material material, ModelDebugName model) {
                    var result = super.get(material, model);
                    if (result.sprite() == blocks.missing() && !material.sprite().equals(MissingTextureAtlasSprite.getLocation())) {
                        throw new AssertionError(model.debugName() + " missing " + material.sprite());
                    }
                    return result;
                }
            };
            var baker = new ModelBakery(EntityModelSet.EMPTY, null, null, Map.of(), items, resolved, discovery.missingModel());
            var baked = baker.bakeModels(materials, Runnable::run).join().itemStackModels();
            int count = 0;
            for (var entry : items.entrySet()) {
                var id = entry.getKey();
                var model = (RangeSelectItemModel.Unbaked) entry.getValue().model();
                var stack = new ItemStack(BuiltInRegistries.ITEM.getOptional(id).orElseThrow());
                testStack(stack, baked.get(id), model.fallback().orElseThrow(), resolved);
                for (var choice : model.entries()) {
                    stack.set(DataComponents.CUSTOM_MODEL_DATA,
                        new CustomModelData(List.of(choice.threshold()), List.of(), List.of(), List.of()));
                    testStack(stack, baked.get(id), choice.model(), resolved);
                    count++;
                }
            }
            if (count != Integer.parseInt(args[1])) throw new AssertionError("Unexpected model count " + count);
            System.out.println("Client baked " + items.size() + " items. Checked " + count +
                " custom models, vanilla fallbacks (none, GUI and fixed), and three animated faces.");
        }
    }
}
