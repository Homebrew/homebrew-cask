cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.350"
  sha256 arm:          "eb81ad4c5b05ceb6a96d090a8ca6e5fb0c70b62c40ebc867340b2959c3e9b2b3",
         intel:        "606b9cc0aeafaca7dffbb3be6b0134eb36d1657fb5c719c6e7a416b0c2f00baf",
         arm64_linux:  "5ffab966ad58c6edf7b58bc7ec5a46f600fbad12cf0244c27fd7389d32589db7",
         x86_64_linux: "0972bc6401c676049a5cf13e99fa331b4185b96d953bd3e42ea8e0f2ba98703f"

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
