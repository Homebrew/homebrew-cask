cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.335"
  sha256 arm:          "b76fab0438c7eecafb5461d11bec1fa038268f393795bed932f3b124bb12d27c",
         intel:        "7bdb1026ff9b96a0d91973a5ab07c8679b0568c1a4c7d26ac19f80e475135e10",
         arm64_linux:  "118fd760c9d782a5068216f28fb5c6f47cdfe14cec629c9236685a96670dc6c8",
         x86_64_linux: "bddfd8542422b9ffa26d9d21e5cad439fa825a211ec471cbe36b79ba51fbd848"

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
