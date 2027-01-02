# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.8.1"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.1/elysium-0.8.1-aarch64-apple-darwin.gz"
      sha256 "1f82b3a2cda65fbecbcc10410f9d4617e67f97f63c6f32b21005926585f8fcd6"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.1/dpm-0.8.1-aarch64-apple-darwin.gz"
        sha256 "6709a023b0c4a299c40d2950c7881e119920353e4ff8d6ef232f862d91a5def0"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.1/elysium-0.8.1-aarch64-unknown-linux-gnu.gz"
      sha256 "3cc833a077fbd496ef455634ff4a40da1c9e500acaaaf87b9451f2ae6f595624"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.1/dpm-0.8.1-aarch64-unknown-linux-gnu.gz"
        sha256 "4ea95c5734bf046de3fd707b22b0b27366062d5a4c734fbf0d11169b761a2711"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.1/elysium-0.8.1-x86_64-unknown-linux-gnu.gz"
      sha256 "77092b29c5dc2f622be63c04d66e668ee25d35a0337ee9d5505e024fc1f0ded1"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.1/dpm-0.8.1-x86_64-unknown-linux-gnu.gz"
        sha256 "a855963e7382d4810a05a875ae05fe4d424608218c925d7d6d40663047d860c6"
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
