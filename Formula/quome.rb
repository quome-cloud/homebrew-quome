class Quome < Formula
  desc "CLI for the Quome platform"
  homepage "https://github.com/quome-cloud/quome-cli"
  version "0.2.61"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.61/quome-darwin-arm64.tar.gz"
      sha256 "e6fdb9c2f96c63e3272f18a10248b76d1f9a132f538e262aa70038b8c076c7a4"
    end
    on_intel do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.61/quome-darwin-x64.tar.gz"
      sha256 "7be651512542529cc1c3554b744b334a79e1d4106715610c7a260c3577248cd4"
    end
  end

  def install
    bin.install "quome"
  end

  test do
    assert_match "quome", shell_output("#{bin}/quome --version")
  end
end
