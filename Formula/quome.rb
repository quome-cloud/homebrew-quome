class Quome < Formula
  desc "CLI for the Quome platform"
  homepage "https://github.com/quome-cloud/quome-cli"
  version "0.2.62"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.62/quome-darwin-arm64.tar.gz"
      sha256 "5d94b55cf297bc0c10ae0479e5628fff37e44e11b69d3eabab18600c0a30747e"
    end
    on_intel do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.62/quome-darwin-x64.tar.gz"
      sha256 "ac4707677cfbff38c833a3c29910b89703e6bbd904aa166cd112efaad059420e"
    end
  end

  def install
    bin.install "quome"
  end

  test do
    assert_match "quome", shell_output("#{bin}/quome --version")
  end
end
