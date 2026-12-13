class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.18.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.0/subspace_0.18.0_darwin_arm64.tar.gz"
      sha256 "2cdf411f3ed1f3d396ea85ba3e6728d94e158925cef1dfe0c2c2ae9d3ebb21d6"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.0/subspace_0.18.0_darwin_amd64.tar.gz"
      sha256 "f2a92bad3b92032fbcc09b0b308bd676c7b4d532a0c431cb80aed8c241e407d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.0/subspace_0.18.0_linux_arm64.tar.gz"
      sha256 "9fd29c03e07c254dcd4dc40cd7e96c02d5c12c685e5dde879c483f8aeecff1e6"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.0/subspace_0.18.0_linux_amd64.tar.gz"
      sha256 "ff5c10163fb908486208d54bc82f1356dec366e7cf7888fd15f31026dd97c22f"
    end
  end

  def install
    bin.install "subspace-tui"
    bin.install_symlink bin/"subspace-tui" => "sr"
    bin.install_symlink bin/"subspace-tui" => "spacedock-review"
    bin.install "subspace-relay-client"
    bin.install_symlink bin/"subspace-relay-client" => "rr"
  end

  test do
    assert_equal "0.18.0", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.18.0", shell_output("#{bin}/sr --version").strip
    assert_equal "0.18.0", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.18.0", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.18.0", shell_output("#{bin}/rr --version").strip
  end
end
