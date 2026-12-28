class SubspaceBeta < Formula
  desc "Native Subspace Review v1 TUI"
  homepage "https://github.com/spacedock-dev/subspace"
  version "0.20.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.0/subspace_0.20.0_darwin_arm64.tar.gz"
      sha256 "de71b6e9435b199a98672352a0366f1fc45e5c23be1ead4ccef5939a1d498554"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.0/subspace_0.20.0_darwin_amd64.tar.gz"
      sha256 "75a9c7d6d951ab8d0be89a0c97220d01c0f115aa673f8c1fad1a15fde9929a91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.0/subspace_0.20.0_linux_arm64.tar.gz"
      sha256 "5ec3a4970cfa350e421230159763972f45f561860f8fe83ddfbcd566aea2b045"
    end
    on_intel do
      url "https://github.com/spacedock-dev/subspace/releases/download/v0.20.0/subspace_0.20.0_linux_amd64.tar.gz"
      sha256 "fe3f82f314d97bc14de49bc650a472bb8e18c7ef12f931c184dff5c115c93056"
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
    assert_equal "0.20.0", shell_output("#{bin}/subspace-tui --version").strip
    assert_equal "0.20.0", shell_output("#{bin}/sr --version").strip
    assert_equal "0.20.0", shell_output("#{bin}/spacedock-review --version").strip
    assert_equal "0.20.0", shell_output("#{bin}/subspace-relay-client --version").strip
    assert_equal "0.20.0", shell_output("#{bin}/rr --version").strip
  end
end
