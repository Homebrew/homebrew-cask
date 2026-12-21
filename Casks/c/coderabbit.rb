cask "coderabbit" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.20261221.1"
  sha256 arm:          "52682ee6f75635b82e4a7f5a8f00aa4a375095e9f31b35bee7df169a7b234013",
         intel:        "b0465d2a7a7b17c3d3d1e00e27398d149fa17595594cf35c943e92b16daec5c7",
         arm64_linux:  "ce4b2f85f30c948e620c1ab7539ef0094b474073136bc158ad99f3a6950cdfcf",
         x86_64_linux: "a0dcae953eda9c555f9ceba8fc97f2096b51a3bb47d7a8021de07b96867d2dad"

  url "https://cli.coderabbit.ai/releases/#{version}/coderabbit-#{os}-#{arch}.zip"
  name "CodeRabbit"
  desc "AI code review CLI"
  homepage "https://www.coderabbit.ai/cli"

  livecheck do
    url "https://cli.coderabbit.ai/releases/latest/VERSION"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "coderabbit"

  zap trash: "~/.coderabbit"
end
