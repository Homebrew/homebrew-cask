cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.337"
  sha256 arm:          "75b51a9f6ec341865954479a8ea2096e4831222816712b51bb32ace1ee45657f",
         intel:        "c42fbaf51be2563b983cc7ec7926688fa1dc994857c1c550220b0099fcdf4d8f",
         arm64_linux:  "1159d8c5981163c3c988f8f543f0314ae2decee19d9c97926bad203ce93fb5ca",
         x86_64_linux: "e102f5752019657477a0f39f9c8eed2bab7bf99e6adbbe4be10f939a8990e282"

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
