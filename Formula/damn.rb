# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.3"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.3/elysium-0.7.3-aarch64-apple-darwin.gz"
      sha256 "66bf4846b882887a08f922d83134a49c5f870b20cc585953e89fc59a9db78336"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.3/dpm-0.7.3-aarch64-apple-darwin.gz"
        sha256 "6ec9504f667d47be97331d2d108495735f422d834f1f0bcbac189138acc2873a"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.3/elysium-0.7.3-aarch64-unknown-linux-gnu.gz"
      sha256 "f43adb1e70d98dfb23353e66379cf5d30bb203d5462cf62c7ca062e2af73566b"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.3/dpm-0.7.3-aarch64-unknown-linux-gnu.gz"
        sha256 "d343cc2f29b3a9cff065fd0aeebb55966b98e26e501c40b4aa36fb94f190d776"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.3/elysium-0.7.3-x86_64-unknown-linux-gnu.gz"
      sha256 "7622875f2dae9c416d3408f08125fbc650eb55b308a1c33e46196359bf580726"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.3/dpm-0.7.3-x86_64-unknown-linux-gnu.gz"
        sha256 "c78be84ef054286d1311b5b686eb9e7e10919cc0ea38bc3dba555fb12aac39f5"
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
