class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.11.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.0/compass_3.11.0_darwin_arm64.tar.gz"
      sha256 "c8a14cf16decad7ad480443cbeec374d090fca86d9bfafeaeb9fc3f8d84ed26a"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.0/compass_3.11.0_darwin_amd64.tar.gz"
      sha256 "bf466fd84d30f9ba9cfb8a8e0c896469a6f0273ecdc553dac46a0a1c0a083f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.0/compass_3.11.0_linux_arm64.tar.gz"
      sha256 "fcfedcdf10f0fa84304bd9678aa9e7f8bfcbcda6a8adc4154154117ab67285bd"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.0/compass_3.11.0_linux_amd64.tar.gz"
      sha256 "e33464f892ed5a6d06e8218452773f9b9e862b270a0e07852ea206e421e22a57"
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
