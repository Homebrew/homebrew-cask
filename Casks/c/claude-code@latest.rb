cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.355"
  sha256 arm:          "6242fc4c883d615fa49ad051efe64b5879bc8d580252cf5e85ebb6860ee64853",
         intel:        "fe99e8b15d56c7411accf28e98ad0d72975520690b4f609ff44e0438d7347ec9",
         arm64_linux:  "9122e782be1afe2477fc686d38ef821670a92d5a9ae1b7a24835bf924b4d9947",
         x86_64_linux: "74c5538dddbdbacc701f55ada9b49f5b28790929678fcefe7e2e0c0331e48eb2"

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
