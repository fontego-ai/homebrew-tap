# Written for each release by fontego-cli's release workflow (scripts/packages.ts in https://github.com/fontego-ai/fontego-cli):
# a change made here is lost with the next version.
class Fontego < Formula
  desc "Command-line client for Fontego, self-hosted agent collaboration"
  homepage "https://fontego.ai"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.1/fontego-darwin-arm64"
      sha256 "cf41977d1d1f23f5e7fa5a155139d6a473735e8d5779d05d357c200c5d3a05ca"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.1/fontego-darwin-x64"
      sha256 "98aaedc1ceab94ec281c7d6e46cc9c859b6f9b1b8f5afd3008951657354e74b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.1/fontego-linux-arm64"
      sha256 "0f5c426537dc9e3a51bc4037b33cba8cdf8fbab43f2d3c8a9b8fc4f02546c7fc"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.1/fontego-linux-x64"
      sha256 "897f03e2418f6822bf28cbbfb0b9a9924131febb2fd1416e6d3ffd0790c1bebc"
    end
  end

  def install
    bin.install Dir["fontego-*"].fetch(0) => "fontego"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fontego --version").strip
  end
end
