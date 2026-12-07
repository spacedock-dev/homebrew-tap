class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.6.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.6.0/compass_3.6.0_darwin_arm64.tar.gz"
      sha256 "8f06f1ce7c4f09cad8417f4d89b3a5ecc60411e76d1f2cd2a365c57053f8879d"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.6.0/compass_3.6.0_darwin_amd64.tar.gz"
      sha256 "0bc5afeb96ab3fb48303453485de7b3dcb86392cd1d2248d73e13d78b59e9476"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.6.0/compass_3.6.0_linux_arm64.tar.gz"
      sha256 "7893684123d188ebd6f46b5533564079ba6b69f54c05881e826c4be36bf871f0"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.6.0/compass_3.6.0_linux_amd64.tar.gz"
      sha256 "e6de52fe25cde782db60e4f916c4369dc68fbb54ee5b1883126dffb52c639d96"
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
