class Monochromium < Formula
  desc "Fast, local-first CLI note-taking app for developers"
  homepage "https://github.com/nelxdev/Monochromium"
  url "https://github.com/nelxdev/Monochromium/releases/download/v0.6.1/monochromium-v0.6.1-macos-universal"
  sha256 "c9215a190a45174e8388b93fbf9429fa6a68e507f71e9c878e68996b2db6c8e7"
  license "MIT"

  livecheck do
    url "https://github.com/nelxdev/Monochromium/releases.atom"
    regex(/[vV]?(\d+(?:\.\d+)+)[._-]?/i)
  end

  def install
    bin.install Dir["monochromium-*-macos-universal"].first => "mono"
  end

  test do
    assert_match "monochromium #{version}", shell_output("#{bin}/mono --version")
  end
end
