class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.19.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.19.0/subspace_0.19.0_darwin_arm64.tar.gz"
      sha256 "d9b1f739767472234caf1ddd4043abdf3bd64c9680a0014e96d8c31bc60c2e6f"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.19.0/subspace_0.19.0_darwin_amd64.tar.gz"
      sha256 "87250e74f371ef2f204ac6fada7f79fc1fefd11a9ad44633a938e58229ae9d0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.19.0/subspace_0.19.0_linux_arm64.tar.gz"
      sha256 "8ab20da364db0be42a2afb9589d4bca910ee36361d3ab5dd2a1f69323d7fbe75"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.19.0/subspace_0.19.0_linux_amd64.tar.gz"
      sha256 "962f970fc2c46269ec4fa2116bb1188d26c896713b9090a7dc2ee0df1bcf63e4"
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
    assert_equal "0.19.0", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.19.0", shell_output("#{bin}/sr --version").strip
    assert_equal "0.19.0", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.19.0", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.19.0", shell_output("#{bin}/rr --version").strip
  end
end
