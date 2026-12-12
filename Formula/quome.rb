class Quome < Formula
  desc "CLI for the Quome platform"
  homepage "https://github.com/quome-cloud/quome-cli"
  version "0.2.63"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.63/quome-darwin-arm64.tar.gz"
      sha256 "480f0d56ba65c442dcbc0e656ec7af3f58b45ba4b7f4ea400f7ea5f842b3bb26"
    end
    on_intel do
      url "https://github.com/quome-cloud/quome-cli/releases/download/v0.2.63/quome-darwin-x64.tar.gz"
      sha256 "f925258ebe80c3a994eae3211fc397921fd3a2fd9ea6350028194e5a609fe459"
    end
  end

  def install
    bin.install "quome"
  end

  test do
    assert_match "quome", shell_output("#{bin}/quome --version")
  end
end
