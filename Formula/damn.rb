# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.1"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.1/elysium-0.7.1-aarch64-apple-darwin.gz"
      sha256 "0f029d570ad332f606a4483fffd80ee8407a2629d111fed6ce689c0100702403"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.1/dpm-0.7.1-aarch64-apple-darwin.gz"
        sha256 "a992abaf34d48aa606759a07591db08b85bd31873c9711b83dc4fa0ef8b71138"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.1/elysium-0.7.1-aarch64-unknown-linux-gnu.gz"
      sha256 "0fcb6aa15d32fa62e401ffc2f02a8ba452ff06575241c0e74d351bd80e52d720"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.1/dpm-0.7.1-aarch64-unknown-linux-gnu.gz"
        sha256 "cab0a98f5f0015c58b00b13be2bbf809db64b4e334b53fa18477feda7022ed36"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.1/elysium-0.7.1-x86_64-unknown-linux-gnu.gz"
      sha256 "9b9fb2e0c39345c4c98d9536636e62ed53c1bf139ed4d92f4c7545a0e2e28049"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.1/dpm-0.7.1-x86_64-unknown-linux-gnu.gz"
        sha256 "3dc869fb1ea380e72c732804d89370123d280dc4797466a829107ba123c01778"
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
