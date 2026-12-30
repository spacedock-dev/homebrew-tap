class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.21.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.0/subspace_0.21.0_darwin_arm64.tar.gz"
      sha256 "b2136b7b2ee88de3aad2f8d70260c110a45b597e4d7046248cb532b7fc3ab781"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.0/subspace_0.21.0_darwin_amd64.tar.gz"
      sha256 "aa7e1b3d0b0b3da0771a6c3bf2e295c17e74911a441b296b713baa06dd61c83f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.0/subspace_0.21.0_linux_arm64.tar.gz"
      sha256 "96dbf714f855414cb50c1d4c9d498b661f57de75782672159ae26982e34288d2"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.0/subspace_0.21.0_linux_amd64.tar.gz"
      sha256 "d2e913f30e2d178c5a8b34215d505149c820b80a633026ec73c540c17f06309b"
    end
  end

  def install
    bin.install "subspace-tui"
    bin.install_symlink bin/"subspace-tui" => "sr"
    bin.install_symlink bin/"subspace-tui" => "spacedock-review"
    bin.install "subspace-relay-client"
    bin.install "rr"
  end

  test do
    assert_equal "0.21.0", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.21.0", shell_output("#{bin}/sr --version").strip
    assert_equal "0.21.0", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.21.0", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.21.0", shell_output("#{bin}/rr --version").strip
  end
end
