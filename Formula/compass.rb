class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.12.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.12.0/compass_3.12.0_darwin_arm64.tar.gz"
      sha256 "59e99ad9a2d59979320fb6ea4aead1c1560f23c5d8f48c52b60b5c5487fc6f8c"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.12.0/compass_3.12.0_darwin_amd64.tar.gz"
      sha256 "83335adc13a063b2a92f2a365c0f49f53e24e6fb5bdd3392b757ce095ef5b749"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.12.0/compass_3.12.0_linux_arm64.tar.gz"
      sha256 "34963b68096e034672b3dd8fecf6b6179b78478edb84d30feb3fc2ba9c375a46"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.12.0/compass_3.12.0_linux_amd64.tar.gz"
      sha256 "f1ca5a7d8d0d27e460d622d894bb672cebaecdb9f95f61cafa2d9413c63a1f17"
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
