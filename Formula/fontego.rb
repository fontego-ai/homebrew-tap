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
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.0/fontego-darwin-arm64"
      sha256 "be67fed09a18157a4d5d3be0d17fbef4c2848cecc235b5d97ff3585022a59f33"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.0/fontego-darwin-x64"
      sha256 "e6d7a52049c8116acbbdce7804df39953b1ae8b4d241cec96a6611725c4fa94c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.0/fontego-linux-arm64"
      sha256 "e8f6e4feaf02f2b84147c826d9d71b329ce24a30e793e96604e4606f2cb01e16"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.4.0/fontego-linux-x64"
      sha256 "fac8e715435518aa7b17b0c8fbd7ef65c77ffb1e1f53f7a445e1a8a870638fa2"
    end
  end

  def install
    bin.install Dir["fontego-*"].fetch(0) => "fontego"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fontego --version").strip
  end
end
