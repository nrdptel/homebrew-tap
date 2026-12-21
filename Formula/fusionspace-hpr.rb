# Written by scripts/release/package_managers.py in nrdptel/fusionspace-eridanus from the
# release's archives; a release replaces it.
class FusionspaceHpr < Formula
  desc "Flight simulator for hobby and high-power rockets"
  homepage "https://hpr.fusionspace.co"
  license all_of: [
    { any_of: ["MIT", "Apache-2.0"] },
    "Apache-2.0",
  ]

  on_macos do
    on_arm do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.0/fusionspace-hpr-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "5e85b0b01d0e81bc63347d9ded52ef421f2a2419b08746d30d97a59c78afa330"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.0/fusionspace-hpr-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "25ac4426294d526d2a6b56931dfef87746d3121765ce9d0808ac627fe54a929c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.0/fusionspace-hpr-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b825870920daf33778346d5f62198209954ca26a51356f3bfd3663d1ff0e1b7"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.0/fusionspace-hpr-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1001b31abe7bf57b516d6df5756bee77f33f71d5c150a75139d079ad1022905"
    end
  end

  def install
    bin.install "hpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hpr --version")
  end
end
