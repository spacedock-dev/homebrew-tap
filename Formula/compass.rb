class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.7.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.0/compass_3.7.0_darwin_arm64.tar.gz"
      sha256 "30f73e51116f89da9ccd1871c8727786aed1d215b976b2b24c26a8b964a63505"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.0/compass_3.7.0_darwin_amd64.tar.gz"
      sha256 "27403322a0164d3a7f997305161163de017ca849489e23a7087115cafa1425c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.0/compass_3.7.0_linux_arm64.tar.gz"
      sha256 "bba8762191a33ac785b93693434ea4093ef9221e47e892b1140a59f4347ee1f1"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.7.0/compass_3.7.0_linux_amd64.tar.gz"
      sha256 "9afe8f5157d1a82df5b29b3c8f43b7cd5e1f5481f875e2610d074dbb2d74dcf9"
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
