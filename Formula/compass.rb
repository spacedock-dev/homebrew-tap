class Compass < Formula
  desc "Agnostic agent cartography and visualization tool"
  homepage "https://github.com/spacedock-dev/compass"
  version "3.9.0"
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.0/compass_3.9.0_darwin_arm64.tar.gz"
      sha256 "81132eddd40f264ab629f2d6c99367fed6a6343d5476f3a1f870c5b24ad9aee3"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.0/compass_3.9.0_darwin_amd64.tar.gz"
      sha256 "e43f0d77f7c75fb921eb513f59449b77eb2be1b3d2893381eabc85777aef75aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.0/compass_3.9.0_linux_arm64.tar.gz"
      sha256 "ee6ded21a71608895dc02b100a024da4e02369c64997cc5194d8ae7548e6b853"
    end
    on_intel do
      url "https://github.com/spacedock-dev/compass/releases/download/v3.9.0/compass_3.9.0_linux_amd64.tar.gz"
      sha256 "deab14a83d13d21af651da4590a4ee7e51cfd9827665f81a2d8baba3618b0aa7"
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
