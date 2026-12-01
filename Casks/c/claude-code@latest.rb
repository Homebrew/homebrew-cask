cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.333"
  sha256 arm:          "f6e6e83714cb7d73c65e2235e1df6a008f44e4668b3cfecc1dea9631c8159d12",
         intel:        "af29ea4396d01a149c6ac30353f7921a6768615c9193f0ece89cf43238334d0b",
         arm64_linux:  "98fbb6645712107686cffc5813b1cf9048611ebf5b7dcc2fe843cebf95ff75b2",
         x86_64_linux: "d8b4eb85b7df544a72d690779048ec5eff60c1475f00cdd4f73d0c473634967b"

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
