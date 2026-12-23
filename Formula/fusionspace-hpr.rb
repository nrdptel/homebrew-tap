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
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.2/fusionspace-hpr-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "7c6c6a2b1f1ef90a70f9473b4c4c3ccb75afbb2c71aca9bcfd229349ba73f2b6"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.2/fusionspace-hpr-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "91b835bc4de7ca6a9982a1aa650ebf3fedb165b5892086fc578af9fdf05cdcca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.2/fusionspace-hpr-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d433563d4c310cd9015118968561289104b5ca7f396fc82e2185d8b0ffaa6a03"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.2/fusionspace-hpr-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3b1409e448a7cc021052506207bef9ac8611ac2788a6a6a67403e859677d9fd"
    end
  end

  def install
    bin.install "hpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hpr --version")
  end
end
