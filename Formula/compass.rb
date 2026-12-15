class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.10.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.10.0/compass_3.10.0_darwin_arm64.tar.gz"
      sha256 "bfdb494d12f0239472592f1bca3947b8abf1a534caae81237ccdb9475e3fbf90"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.10.0/compass_3.10.0_darwin_amd64.tar.gz"
      sha256 "4a3ebd6341599d6c6777bf720b0c715cfff7ef85c046b772b6fc04c4173e3f6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.10.0/compass_3.10.0_linux_arm64.tar.gz"
      sha256 "acb93fab396a6dc031e1db8cd6017cc6d32fbdcbe36e58cb21f35d48c567dce3"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.10.0/compass_3.10.0_linux_amd64.tar.gz"
      sha256 "7507cb4ba006c6cff6e92a8258666070bdd947e6de3f07bc5f53698201f633db"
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
