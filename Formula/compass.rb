class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.9.1"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.1/compass_3.9.1_darwin_arm64.tar.gz"
      sha256 "0820197e73abdbf8139326addffd8c709395837c18f94347da2267a007ac9c04"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.1/compass_3.9.1_darwin_amd64.tar.gz"
      sha256 "32a4d3726c2b070daf6db3b1a4b99d7252708a8f7be85552af9b5592d4749872"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.1/compass_3.9.1_linux_arm64.tar.gz"
      sha256 "0cda161d0e8acd36db332bc07345ef3b95b8735d1dc9ac96244b48e74253caa8"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.1/compass_3.9.1_linux_amd64.tar.gz"
      sha256 "42cc68d46eb9dfba11835f04ec7570967ada510f55d0bd3055e7f115cc77f7c6"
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
