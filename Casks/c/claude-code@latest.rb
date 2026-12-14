cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.347"
  sha256 arm:          "5dc9dac5dede526b8c9fc7b8cceebc3c8b731f0bf705ba59b569897412894e57",
         intel:        "39cf563e114bd99f1fddda6e12cd0732e2ca608aceafbe345ecfd48449dbea48",
         arm64_linux:  "de4bc35db98b4fe09ebfb22ef405aa2f713b6fb51789540b82af90d765c34874",
         x86_64_linux: "4e4eea994ca6eb684ac161b897e1871aa286d900b57cd7a0a813c96cdc394fb9"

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
