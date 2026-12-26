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
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.3/fusionspace-hpr-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "bd34a9a31908ceadb18b7deb1361cc74a22c730b3f518847a20132c8e48a8bb3"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.3/fusionspace-hpr-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "8f1e709527ac3d2907dd5f6d9207ccea6ccd69310fc4c897d7decf4791d6fd4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.3/fusionspace-hpr-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2a386686dbfb3d2da690273e3508b6bc2dedffcad1f10812ec861932b3ee422"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.3/fusionspace-hpr-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24d4068556cf9c0c4c50980deae5c6339fcb6c0d179c0eaebc923384baf63185"
    end
  end

  def install
    bin.install "hpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hpr --version")
  end
end
