class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.8.1"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.1/compass_3.8.1_darwin_arm64.tar.gz"
      sha256 "21e5e258fb2501c8e2c91d501b79023c5f98cf505f4d2436bb80cd962cc80b65"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.1/compass_3.8.1_darwin_amd64.tar.gz"
      sha256 "77d16e08bfa8c72c188d18f764ba38346e52bac07a108d3412c7070a8209ffcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.1/compass_3.8.1_linux_arm64.tar.gz"
      sha256 "b42f3426a2e1b54eafbc3be3e9ea3c3806cc14f4ccee6b6b0a222d4a1645201b"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.8.1/compass_3.8.1_linux_amd64.tar.gz"
      sha256 "3a5b227ddfca885bcec2f7d7f25401f8988e819acb0227587f5e75226b18376a"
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
