cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.358"
  sha256 arm:          "82c0947e258f28cc8531d6d37fb367f06f2731c9bc06368a54038250c34b8d89",
         intel:        "eecc86ad5372e942031159798bd6a37d2652a57fc750fabde95469ee72310870",
         arm64_linux:  "8e28298e689f84b8fbe66f09ecf9acade601a50383a2bf4631bb33dd1c21c401",
         x86_64_linux: "b4867406bbf4053e627d466a46dde08b509962e4f0cd240deefc08ed440617d5"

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
