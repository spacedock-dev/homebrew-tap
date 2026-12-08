class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.7.1"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.1/compass_3.7.1_darwin_arm64.tar.gz"
      sha256 "560995dc540c40c31326132e2fd6c28996d9b98716802b5dab4088c318956db6"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.1/compass_3.7.1_darwin_amd64.tar.gz"
      sha256 "9954ca132304e73aa59c387559c00ca931095fe738bc61ae0c1106430781d2bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.1/compass_3.7.1_linux_arm64.tar.gz"
      sha256 "b1fc2c317ef6b0651ece30c4c40e6ed0d47c8d5f6e175567b4f2fa728ffb2d73"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.1/compass_3.7.1_linux_amd64.tar.gz"
      sha256 "0c5b4b5b3ff3e78ef68daef71ee791e621f9565e2e7ba927dec3e2c0eebc5878"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"compass" => "compass"
    bin.install_symlink libexec/"compass" => "spacedock-compass"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compass --version")
  end
end
