class Quome < Formula
  desc "CLI for the Quome platform"
  homepage "https://github.com/quome-cloud/quome-cli"
  version "0.2.58"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.58/quome-darwin-arm64.tar.gz"
      sha256 "330e5ce08f51ba2ea7a36d3e73ab46c99268473df1892fa9b9165a7d636e1d68"
    end
    on_intel do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.58/quome-darwin-x64.tar.gz"
      sha256 "8176a89c14a1587a35c65317c3df8ee0295c9762ee415463cbb8a4b4b81e2af4"
    end
  end

  def install
    bin.install "quome"
  end

  test do
    assert_match "quome", shell_output("#{bin}/quome --version")
  end
end
