cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.340"
  sha256 arm:          "20acc3551e32efebaca0a3baba9902a3215545fe0b50fa692de593b3fb31b91f",
         intel:        "1f8059727bce5863fa1d7119081cb21389cf46890afbb22b33080a97926c03ce",
         arm64_linux:  "1b4d58966e975d11ad2c7d93ff9bb534d827ebe6ea0e14567089e45804a8fb2a",
         x86_64_linux: "cbb5466c580f0d0dbff671571eba215867736d43af8e7b894446fd4393aac5b4"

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
