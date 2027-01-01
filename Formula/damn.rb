# Written by scripts/formula.py from the release's own checksums; the
# update workflow keeps it at the latest release. Edit the script, not this.
class Damn < Formula
  desc "One programming language for every platform: apps, games, web, tools"
  homepage "https://damnlang.org"
  version "0.7.4"
  license "MIT"

  on_macos do
    # Macs on Apple silicon (the releases have no Intel Mac binary).
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.4/elysium-0.7.4-aarch64-apple-darwin.gz"
      sha256 "d0c425da2467d758ff9f5da24e0cf3a294ca780e2e0775a150e4d61a75e2628b"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.4/dpm-0.7.4-aarch64-apple-darwin.gz"
        sha256 "b766a493c860ac0dda1d00dff6e32e5e4d99582a62e6143cfb9bd263aada83f6"
      end
    end
  end

  on_linux do
    # Sound for games (the binary links ALSA).
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.4/elysium-0.7.4-aarch64-unknown-linux-gnu.gz"
      sha256 "a915c7d11f6f77dca01fba253df81049c4364e0a13589b225ec963dde65bfa7c"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.4/dpm-0.7.4-aarch64-unknown-linux-gnu.gz"
        sha256 "1119790043c17530e521983dcc42c473f697634134169adf2415e64c34307054"
      end
    end
    on_intel do
      url "https://github.com/imstevetran/damn/releases/download/v0.7.4/elysium-0.7.4-x86_64-unknown-linux-gnu.gz"
      sha256 "f75887509b7635f44e79f04d6a4527b60c3adbd30e03c6db6ec078de0143ba00"

      resource "dpm" do
        url "https://github.com/imstevetran/damn/releases/download/v0.7.4/dpm-0.7.4-x86_64-unknown-linux-gnu.gz"
        sha256 "4e1512c47749ad6cc69bcbf56fe09fd5674bfc4f53be5a7233a3f9eb7d499351"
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
