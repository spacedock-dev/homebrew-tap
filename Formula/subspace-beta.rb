class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.21.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.1/subspace_0.21.1_darwin_arm64.tar.gz"
      sha256 "79316434bb6a322f4ab5ebbfebe845350ecf06ecde72c9d70527d6a7a400d31b"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.1/subspace_0.21.1_darwin_amd64.tar.gz"
      sha256 "2ba66c911fce64787343d3f4dd605ad8d69ef1310f6a4b728788931af89799f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.1/subspace_0.21.1_linux_arm64.tar.gz"
      sha256 "7964d3076b3615f349f64363c7ffdac13bf0ef95e876b4e9cdec94ce3031484a"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.21.1/subspace_0.21.1_linux_amd64.tar.gz"
      sha256 "18d1d6e8aa537ffb39fea45376beaa41e76b18c8dbac6082655f5ba756c5126a"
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
    assert_equal "0.21.1", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.21.1", shell_output("#{bin}/sr --version").strip
    assert_equal "0.21.1", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.21.1", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.21.1", shell_output("#{bin}/rr --version").strip
  end
end
