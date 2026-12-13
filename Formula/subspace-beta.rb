class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.18.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.1/subspace_0.18.1_darwin_arm64.tar.gz"
      sha256 "752c36c3b563965db3788faab5a16426e4b4671926d47d5ab38ff5dafd9801b7"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.1/subspace_0.18.1_darwin_amd64.tar.gz"
      sha256 "5e479795543cf5648abd644671ae9b38d43c207da7b859be661d0533d7334995"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.1/subspace_0.18.1_linux_arm64.tar.gz"
      sha256 "9e54e8877eea1aa26cd2d11ba9d28a4a2de669723d3ae99384fe14b3dc67ac96"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.18.1/subspace_0.18.1_linux_amd64.tar.gz"
      sha256 "6832117e5fb7f5f200fb0f1b2d3979aa0ed33d1516c85a98107e64f4dff479c4"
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
    assert_equal "0.18.1", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.18.1", shell_output("#{bin}/sr --version").strip
    assert_equal "0.18.1", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.18.1", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.18.1", shell_output("#{bin}/rr --version").strip
  end
end
