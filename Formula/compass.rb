class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.4.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.4.0/compass_3.4.0_darwin_arm64.tar.gz"
      sha256 "a3d54a57ada9832793a22882c8453812f14e41a5be74ae0f7d8ded625176b96d"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.4.0/compass_3.4.0_darwin_amd64.tar.gz"
      sha256 "dc0233a484bfa23ae98840cc597b2affd38bfb7c94cf65bb6550e1bb40adcce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.4.0/compass_3.4.0_linux_arm64.tar.gz"
      sha256 "2c9f6c95ecc50a2de8b4b1773d4bfada2042e2ad6748724443e70d6b885926df"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.4.0/compass_3.4.0_linux_amd64.tar.gz"
      sha256 "a00ec9e0ae35f693b243c002ef827068b94798fc7b0e34133a0648308fe680b3"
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
