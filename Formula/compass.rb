class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.8.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.0/compass_3.8.0_darwin_arm64.tar.gz"
      sha256 "4afd864cf51d4427363ed7a953c4e214a1e0398d3370920cd065ec60a4709d84"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.0/compass_3.8.0_darwin_amd64.tar.gz"
      sha256 "ad56c87446a1c724f47c2ec74d933cda1f7c3ca92a12f08bb5011d7c98bf5ded"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.0/compass_3.8.0_linux_arm64.tar.gz"
      sha256 "9fd347e3c77ea9c7e4c80958b22f1ad8768d55a4f13c210e7ba1671e54cdbce7"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.0/compass_3.8.0_linux_amd64.tar.gz"
      sha256 "c1b4eea3237d6955820ae50ba44fe5b491141c64161e829944572e7097d46ec3"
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
