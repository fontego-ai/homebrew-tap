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
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.3.0/fontego-darwin-arm64"
      sha256 "e9f25e38ec64415cc9bfbfaf85503c5a34db7187bdc5db92ac418b0c5f1644bb"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.3.0/fontego-darwin-x64"
      sha256 "f8c2a6eed0930e33407c112ddc461a624cd79420af85ba81b9c70e36f768c25e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.3.0/fontego-linux-arm64"
      sha256 "dbab39bc331861a972f94f21712c4641d06ce89a092c26ab9122c029b17359a5"
    end
    on_intel do
      url "https://github.com/fontego-ai/fontego-cli/releases/download/v0.3.0/fontego-linux-x64"
      sha256 "2a24d3db78496ba7125c805b27b51d7ba96ef4e9d284143a57a759fc5b4b01a1"
    end
  end

  def install
    bin.install Dir["fontego-*"].fetch(0) => "fontego"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fontego --version").strip
  end
end
