"""Write Formula/damn.rb for a release of imstevetran/damn.

Reads the release's assets and their sha256 digests from GitHub's API
(passed as JSON on stdin: `gh api repos/imstevetran/damn/releases/latest`).
"""
import json
import sys

release = json.load(sys.stdin)
version = release["tag_name"].lstrip("v")
assets = {a["name"]: a for a in release["assets"]}


def asset(tool_names, target):
    """The first asset of one of the tools (its newer name first) for a target."""
    for tool in tool_names:
        name = f"{tool}-{version}-{target}.gz"
        if name in assets:
            a = assets[name]
            return a["browser_download_url"], a["digest"].split(":", 1)[1]
    raise SystemExit(f"no {'/'.join(tool_names)} binary for {target} in v{version}")


COMPILER = ["damn", "elysium"]
PACKAGES = ["dpm", "epm"]


def block(target, indent):
    url, sha = asset(COMPILER, target)
    purl, psha = asset(PACKAGES, target)
    pad = " " * indent
    return (
        f'{pad}url "{url}"\n'
        f'{pad}sha256 "{sha}"\n\n'
        f'{pad}resource "dpm" do\n'
        f'{pad}  url "{purl}"\n'
        f'{pad}  sha256 "{psha}"\n'
        f"{pad}end\n"
    )


print(f'''# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "{version}"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
{block("aarch64-apple-darwin", 6)}    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
{block("aarch64-unknown-linux-gnu", 6)}    end
    on_intel do
{block("x86_64-unknown-linux-gnu", 6)}    end
  end

  def install
    bin.install Dir["{{damn,elysium}}-*"].first => "damn"
    bin.install_symlink "damn" => "elysium"
    bin.install_symlink "damn" => "ely"
    resource("dpm").stage do
      bin.install Dir["{{dpm,epm}}-*"].first => "dpm"
    end
    bin.install_symlink "dpm" => "epm"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/damn --version")
    (testpath/"hello.dn").write <<~EOS
      func main() {{
          print("hello")
      }}
    EOS
    system bin/"damn", "check", testpath/"hello.dn"
  end
end''')
