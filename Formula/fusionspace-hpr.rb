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
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.1/fusionspace-hpr-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "0399209fc2c1e8c160cba22212a9de5fbcfc89d92bf7683a0dbb5ee99086fd1b"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.1/fusionspace-hpr-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "d0e9f9f036de7ba485eb963111a32a83a460319dfcb0a985e8ddb9341bed8cea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.1/fusionspace-hpr-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be45c2e97fb6ee96dddd59f6d69149bb1b123da914fb3764a6ba7bb13282a140"
    end

    on_intel do
      url "https://github.com/nrdptel/fusionspace-eridanus/releases/download/v0.2.1/fusionspace-hpr-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50473433133b546584542c485ab65baabcbaecf39adc51e1cfe3f6382a20fb8c"
    end
  end

  def install
    bin.install "hpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hpr --version")
  end
end
