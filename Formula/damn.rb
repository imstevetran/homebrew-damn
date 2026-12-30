# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.0"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.0/elysium-0.7.0-aarch64-apple-darwin.gz"
      sha256 "dc692baf36a92cc9acb2746846bd3fbd7ef1ba41ead5b46c319c7438d70fc776"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.0/epm-0.7.0-aarch64-apple-darwin.gz"
        sha256 "0f674f0da71b045cace8c4469a5afa937a88e77f01fe2a792bd9461ba4555335"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.0/elysium-0.7.0-aarch64-unknown-linux-gnu.gz"
      sha256 "3c3384e9ed7f60787c5a8ad077d18560afd34540b5a2bfa7251479556545c814"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.0/epm-0.7.0-aarch64-unknown-linux-gnu.gz"
        sha256 "8483d7b532d20db7e1b44cf3e90f107b9eb46d1e2508d6e0f52d5b5832d97fc5"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.0/elysium-0.7.0-x86_64-unknown-linux-gnu.gz"
      sha256 "f17dfb79ccc9cc62a7c413b4cebbac2fbe76ef5a2a07bd9134879afd77d39116"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.0/epm-0.7.0-x86_64-unknown-linux-gnu.gz"
        sha256 "6ea2c367e71c4d593473ccdc9f9740f0e4a42a55cca80a217adc4a35e0e7d844"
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
