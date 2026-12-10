class Quome < Formula
  desc "CLI for the Quome platform"
  homepage "https://github.com/quome-cloud/quome-cli"
  version "0.2.60"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.60/quome-darwin-arm64.tar.gz"
      sha256 "d0ac552ca146b17ae4cd038ff945371c265198b5943364d265330f90143c4978"
    end
    on_intel do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.60/quome-darwin-x64.tar.gz"
      sha256 "e8d29bef717c91b321f14d3f0844816483a4ea25d9733ab64b3158fa612b8149"
    end
  end

  def install
    bin.install "quome"
  end

  test do
    assert_match "quome", shell_output("#{bin}/quome --version")
  end
end
