cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.348"
  sha256 arm:          "a95db1e78c6bc8c8554f5b88f3db8876b0990f60947bfc394bfd6aab237dedfc",
         intel:        "45ed6967930db0554af970dd7685b489b8e3462bc819a1191a60efa050c495d9",
         arm64_linux:  "e39ac5dcb574a0bb2055c2e1b192f9ec81e4a2b9d42fd07e7fa119d04f06f8ee",
         x86_64_linux: "4b9d91c439fe61367d06c797a894a59838b82b8b381425660361cf04cfcc5257"

  url "https://downloads.claude.ai/claude-code-releases/#{version}/#{os}-#{arch}/claude"
  name "Claude Code"
  desc "Terminal-based AI coding assistant"
  homepage "https://claude.com/product/claude-code"

  livecheck do
    url "https://downloads.claude.ai/claude-code-releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  conflicts_with cask: "claude-code"

  binary "claude"

  zap trash: [
        "~/.cache/claude",
        "~/.claude.json*",
        "~/.config/claude",
        "~/.local/bin/claude",
        "~/.local/share/claude",
        "~/.local/state/claude",
        "~/Library/Caches/claude-cli-nodejs",
      ],
      rmdir: "~/.claude"
end
