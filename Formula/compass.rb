class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.9.2"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.2/compass_3.9.2_darwin_arm64.tar.gz"
      sha256 "8d96da52ba9e9b07b9fc83c56beedd3e5c0f555140bdc5391d5daa31c57eaf3e"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.2/compass_3.9.2_darwin_amd64.tar.gz"
      sha256 "15521183b5e563e2a6bd2365d4c6b905b4d202265118b88b432744d318cd0586"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.2/compass_3.9.2_linux_arm64.tar.gz"
      sha256 "5eb99c85e3c453ddb40993689f1f7223334b0c5917a4d5700afa2d94828d6d40"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.2/compass_3.9.2_linux_amd64.tar.gz"
      sha256 "34641b6d4ad370858048f4e741e16e7b037b9e337ab8d1c8458bfc4f277d388c"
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
