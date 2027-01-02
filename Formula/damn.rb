# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.8.0"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.0/elysium-0.8.0-aarch64-apple-darwin.gz"
      sha256 "747dc16cc8879139c130ce6729f29e79cb999784edc75584b156d63358753740"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.0/dpm-0.8.0-aarch64-apple-darwin.gz"
        sha256 "5560c63ab5acc5ad19b2613cf465bd31baa5211eaf079e44f1e38c673c489c1c"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.0/elysium-0.8.0-aarch64-unknown-linux-gnu.gz"
      sha256 "5bebd6bba329fe839f8128491b0bef409d7f5b989a4458534aa8cb24bde56c2c"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.0/dpm-0.8.0-aarch64-unknown-linux-gnu.gz"
        sha256 "a0f5257e0a3230eeb221e635a71f1a97c5ea57c8e47feb178fe86a6810dcf486"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.8.0/elysium-0.8.0-x86_64-unknown-linux-gnu.gz"
      sha256 "d090029458e9081261f5d45236d74a46fe620d663ef68e3cd2d408297aa71b43"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.8.0/dpm-0.8.0-x86_64-unknown-linux-gnu.gz"
        sha256 "d4d66ab8c0d5e8142da3dcf570dd6b5dd30c2bf3b9fdf6cdd0dc906df7d3eb82"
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
