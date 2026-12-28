class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.11.1"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.1/compass_3.11.1_darwin_arm64.tar.gz"
      sha256 "2a43319488fdc5229e24e081885582ccd2765cf9a5494d47d28e3f25cf141969"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.1/compass_3.11.1_darwin_amd64.tar.gz"
      sha256 "f72cd456b7b64cec6f3c9be55a8d5df9656b2ec4aa970c7156f696dbb9fd5d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.1/compass_3.11.1_linux_arm64.tar.gz"
      sha256 "09ee27271e6aaae4873f49b9523cfff77e65d4bd247ff9793457cc72023cd366"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.11.1/compass_3.11.1_linux_amd64.tar.gz"
      sha256 "2c181bf2d394ea88bc8ef9e9c2ef427b68f1569ae82baa74334a66fe11c5eae5"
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
