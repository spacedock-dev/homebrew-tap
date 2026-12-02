class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.5.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.5.0/compass_3.5.0_darwin_arm64.tar.gz"
      sha256 "506f44ebd8e88bc77e17a896ac6af36e7e46bbba8c68b550bbe8c7ac03dd62ce"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.5.0/compass_3.5.0_darwin_amd64.tar.gz"
      sha256 "c1a082ad69e0bac990760dcca24f82b2bc5580eb7aceb29451e58e12b3d3ece6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.5.0/compass_3.5.0_linux_arm64.tar.gz"
      sha256 "1ac3874d72f82f56025e2c2240f170de466d24ba373d28716ce296a1594a5822"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.5.0/compass_3.5.0_linux_amd64.tar.gz"
      sha256 "0eb16b10372421cdf01a44e30af76b39495a22d37091c12b473a470db85a3009"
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
