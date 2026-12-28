class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.20.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.1/subspace_0.20.1_darwin_arm64.tar.gz"
      sha256 "58e5e5be484eadcc03576df3d54bbf14504df127c0e7380efd25b59cb054a4ee"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.1/subspace_0.20.1_darwin_amd64.tar.gz"
      sha256 "3ab5e7be48403f26da3dfb8e9ad4abbb0deb449d5842d47240b8c975d3fdcbda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.1/subspace_0.20.1_linux_arm64.tar.gz"
      sha256 "75190dfd36fcef464cdc58442bb43a17467f012d969783bd92d77c92571c857c"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.1/subspace_0.20.1_linux_amd64.tar.gz"
      sha256 "6c1d970fdd41a221ad39e06e8c4c93707500d6894fa5755a5f98eb3d44ad0d8e"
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
    assert_equal "0.20.1", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.20.1", shell_output("#{bin}/sr --version").strip
    assert_equal "0.20.1", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.20.1", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.20.1", shell_output("#{bin}/rr --version").strip
  end
end
