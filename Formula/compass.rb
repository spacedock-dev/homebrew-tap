class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.14.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.14.0/compass_3.14.0_darwin_arm64.tar.gz"
      sha256 "833f87aa24c9669b5e6d8fe11060ff2022875ccb7ae34e75840ba9a1b8e76b03"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.14.0/compass_3.14.0_darwin_amd64.tar.gz"
      sha256 "b5df1ede6af5862ea1f30e68d9168f30bee8358bc70601aa159d097e9925197b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.14.0/compass_3.14.0_linux_arm64.tar.gz"
      sha256 "d758188ec9cee89712bc861c18ed5cf3c9a8f875328c3506057e467e300995de"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.14.0/compass_3.14.0_linux_amd64.tar.gz"
      sha256 "2bff9e7df4df349bf3c7914f95977d55fffdae4905474ba2cc26cecc062cb8b3"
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
