class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.13.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.13.0/compass_3.13.0_darwin_arm64.tar.gz"
      sha256 "25bf0f581acdc2661a1cd58c16a230864496a02abf9aea698131c22538ed60f5"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.13.0/compass_3.13.0_darwin_amd64.tar.gz"
      sha256 "c8145d18f0486fe2b51da65bc8beb6c1e079a23f6b7d948640a76a407796ea38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.13.0/compass_3.13.0_linux_arm64.tar.gz"
      sha256 "514bb0517753fc458dab85cda72d6d0c75226c3a9e1edc2b43abc429c75efa4f"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.13.0/compass_3.13.0_linux_amd64.tar.gz"
      sha256 "6901dbc2c24a46a3b8a9966956c40ca7b384adc1b931c54186bba9ab370a4421"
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
