"""Run Barrelbot in a fresh local vanilla world with no dependencies beyond Java and Python."""
from __future__ import annotations

import argparse
import contextlib
import hashlib
import json
import queue
import re
import shutil
import socket
import subprocess
import tempfile
import threading
import time
import uuid
from pathlib import Path

from gameplay import puzzles

ROOT = Path(__file__).resolve().parents[1]


class Server:
    def __init__(self, directory, jar, classic, java="java", *, level_properties="", players=("barreltester",)):
        self.classic = classic
        self.messages = queue.Queue()
        self.log = []
        self.results = {}
        with socket.socket() as probe:
            probe.bind(("127.0.0.1", 0))
            self.port = probe.getsockname()[1]
        (directory / "server.properties").write_text(
            f"server-ip=127.0.0.1\nserver-port={self.port}\n"
            "online-mode=false\nwhite-list=true\nnetwork-compression-threshold=-1\n"
            "pause-when-empty-seconds=-1\nview-distance=3\nsimulation-distance=3\n"
            "spawn-protection=0\nlevel-seed=341\ndifficulty=peaceful\n"
            + level_properties
        )
        # Minecraft uses a name-based UUID for an offline player. Seed the
        # allowlist locally so tests never look up this fixture as an account.
        profiles = []
        for name in players:
            digest = hashlib.md5(f"OfflinePlayer:{name}".encode(), usedforsecurity=False).digest()
            profiles.append({"name": name, "uuid": str(uuid.UUID(bytes=digest, version=3))})
        (directory / "whitelist.json").write_text(json.dumps(profiles))
        self.process = subprocess.Popen(
            [java, "-Xmx1500M", "-jar", str(jar.resolve()), "nogui"],
            cwd=directory, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT, text=True, errors="replace",
        )
        threading.Thread(target=self._reader, daemon=True).start()

    def _reader(self):
        for line in self.process.stdout:
            line = re.sub(r"\x1b\[[0-9;]*m", "", line)  # ANSI colors in Paper console output
            self.log.append(line.rstrip())
            self.messages.put(line)
        self.messages.put(None)

    def send(self, *commands):
        self.process.stdin.write("\n".join(commands) + "\n")
        self.process.stdin.flush()

    def wait(self, token, timeout=20):
        until = time.monotonic() + timeout
        output = []
        while time.monotonic() < until:
            try:
                line = self.messages.get(timeout=until - time.monotonic())
            except queue.Empty:
                break
            if line is None:
                break
            output.append(line)
            if token in line:
                return "".join(output)
        raise RuntimeError(f"Server stopped or timed out waiting for {token!r}")

    def batch(self, *commands):
        self.send(*commands, "say BARRELBOT_READY")
        return self.wait("[Server] BARRELBOT_READY")

    def load_chunks(self):
        self.batch("forceload add 0 0 31 31")
        deadline = time.monotonic() + 30
        checks = " ".join(f"if loaded {x} 200 {z}" for x in (1, 29) for z in (1, 29))
        while time.monotonic() < deadline:
            if "CHUNKS_OK" in self.batch(f"execute {checks} run say CHUNKS_OK"):
                return
            time.sleep(0.1)
        raise RuntimeError("Test chunks did not load within 30 seconds")

    def check(self, name, *conditions, timeout=0):
        """Require positive server feedback for every assertion, including 'unless'."""
        if name in self.results:
            raise ValueError(f"Duplicate test name {name}")
        until = time.monotonic() + timeout
        attempt = 0
        while True:
            # Paper can deliver /say out of order, even after the batch marker.
            # Only count a positive reply for this particular test and attempt.
            prefix = f"BB_PASS_{len(self.results)}_{attempt}_"
            pending = {f"[Server] {prefix}{i}!": cond for i, cond in enumerate(conditions)}
            output = self.batch(*(f"execute {cond} run say {prefix}{i}!"
                                  for i, cond in enumerate(conditions)))

            def consume(line):
                # A syntax error can echo the marker but never as a chat reply.
                if "[Server] " in line:
                    pending.pop(line[line.index("[Server] "):].rstrip(), None)

            for line in output.splitlines():
                consume(line)
            deadline = time.monotonic() + 0.15
            while pending and time.monotonic() < deadline:
                try:
                    line = self.messages.get(timeout=max(0, deadline - time.monotonic()))
                except queue.Empty:
                    break
                if line is None:
                    raise RuntimeError("Server stopped during " + name)
                consume(line)
            failures = list(pending.values())
            if not failures or time.monotonic() >= until:
                break
            attempt += 1
        self.results[name] = not failures
        print(("FAIL" if failures else "PASS"), name, *failures, flush=True)

    def close(self):
        if self.process.poll() is None:
            with contextlib.suppress(BrokenPipeError):
                self.send("stop")
            try:
                self.process.wait(timeout=30)
            except subprocess.TimeoutExpired:
                self.process.kill()
                self.process.wait()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jar", required=True, type=Path, help="Official vanilla server JAR")
    parser.add_argument("--eula", required=True, type=Path, help="Your existing server eula.txt")
    parser.add_argument("--pack", type=Path, default=ROOT / "build/barrelbot_data_pack")
    parser.add_argument("--classic", action="store_true", help="Run shared cases against 1.20.4")
    parser.add_argument("--log", type=Path, help="Optional path to the disposable server log")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="barrelbot-") as temp:
        world = Path(temp)
        shutil.copyfile(args.eula, world / "eula.txt")
        packs = world / "world/datapacks"
        packs.mkdir(parents=True)
        if args.pack.is_dir():
            shutil.copytree(args.pack, packs / "barrelbot")
        else:
            shutil.copyfile(args.pack, packs / "barrelbot.zip")
        server = Server(world, args.jar, args.classic)
        try:
            server.wait("Done (", 120)
            expected = "1.20.4" if args.classic else "26.3"
            if not any(f"Starting minecraft server version {expected}" in line for line in server.log):
                raise RuntimeError(f"Expected vanilla server {expected}")
            server.load_chunks()
            puzzles(server)
            if not args.classic:
                from player import interactions
                interactions(server)
        except Exception:
            print("\n".join(server.log[-25:]))
            raise
        finally:
            server.close()
            if args.log:
                args.log.write_text("\n".join(server.log) + "\n")
        errors = [line for line in server.log if "/ERROR]" in line or "Failed to load function" in line
                  or "Unknown or incomplete command" in line or "<--[HERE]" in line
                  or "Couldn't load tag" in line or "Failed to parse" in line]
        for message in errors[:15]:
            print(message)
        passed = sum(server.results.values())
        print(f"{passed}/{len(server.results)} cases passed, {len(errors)} server errors")
        return int(bool(errors) or passed != len(server.results) or server.process.returncode != 0)


if __name__ == "__main__":
    raise SystemExit(main())
