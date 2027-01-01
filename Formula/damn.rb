# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.5"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.5/elysium-0.7.5-aarch64-apple-darwin.gz"
      sha256 "0cd213bccd3878f53435d3949841025e5089d352b6164c8281d70cc2b20ccefa"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.5/dpm-0.7.5-aarch64-apple-darwin.gz"
        sha256 "51faa07958b63c2a2f4324f87a1aa228aeaa32d7d01aa51b04a34e822d07e192"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.5/elysium-0.7.5-aarch64-unknown-linux-gnu.gz"
      sha256 "63257583e7cedf8f1ee3a762ef78c3fe91335fe013310afe11fe47b71772531e"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.5/dpm-0.7.5-aarch64-unknown-linux-gnu.gz"
        sha256 "facbe397d4b015def0bfb80fe3727c526b853a4ca953e3a09e61d6dd5b5fc888"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.5/elysium-0.7.5-x86_64-unknown-linux-gnu.gz"
      sha256 "3e4e4342923e6769ef2622346a12dc98101caabd2d50a3a4cc04f96602efd51f"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.5/dpm-0.7.5-x86_64-unknown-linux-gnu.gz"
        sha256 "d37d9223d937606ecd9f28ee5e50984164580d4f9fea1f30c090fc041fbe6f1c"
      end
    end
  end

  def install
    bin.install Dir["{damn,elysium}-*"].first => "damn"
    bin.install_symlink "damn" => "elysium"
    bin.install_symlink "damn" => "ely"
    resource("dpm").stage do
      bin.install Dir["{dpm,epm}-*"].first => "dpm"
    end
    bin.install_symlink "dpm" => "epm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/damn --version")
    (testpath/"hello.dn").write <<~EOS
      func main() {
          print("hello")
      }
    EOS
    system bin/"damn", "check", testpath/"hello.dn"
  end
end
