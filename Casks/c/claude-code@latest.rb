cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.339"
  sha256 arm:          "0f3681c1426926c04e2f9355e13cf5770c77ab228842d1e6cb420c95aeda3614",
         intel:        "849990fe71e4453162ee1aa0de179ace32661450d1eb8f4d637617cd27603a84",
         arm64_linux:  "6816b863877869ff48bb0cbe13f6a818696778306bebf698cd8d36e6cdabc903",
         x86_64_linux: "d75a18d2410ad9e4975803acf90135def745fa25a676baf84387265e82254bfe"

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
