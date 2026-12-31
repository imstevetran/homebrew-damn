# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.2"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.2/elysium-0.7.2-aarch64-apple-darwin.gz"
      sha256 "99ab5603a208d5eb5c0811af41ac345559314c983926d7ae0843494284e03441"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.2/dpm-0.7.2-aarch64-apple-darwin.gz"
        sha256 "cea77b116887b88d6dda6f92818c99324cf44d05a49f693c8978984d617899f9"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.2/elysium-0.7.2-aarch64-unknown-linux-gnu.gz"
      sha256 "dfbf3aeee1fce35dec066b0c76e8da3a8d517f564daf909eef8fd960dc56be76"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.2/dpm-0.7.2-aarch64-unknown-linux-gnu.gz"
        sha256 "a1a22e60a55cf39f408b0338aad0e6389943477f26dec754082c57bacf24d04b"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.2/elysium-0.7.2-x86_64-unknown-linux-gnu.gz"
      sha256 "4a36353b3d399f5a3923c379e335f1827b2bbb12e99179acad17f74c6f936485"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.2/dpm-0.7.2-x86_64-unknown-linux-gnu.gz"
        sha256 "f655a9853481443e13d29018a2d93c11c715b753b398751ce9a9c7ba11975da4"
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
