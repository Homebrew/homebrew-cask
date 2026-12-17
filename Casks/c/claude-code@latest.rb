cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.351"
  sha256 arm:          "0f19a841eeb28706d4264421655fdf2a456d256ec2f3a154ee7f0bce0171634c",
         intel:        "28fc772f11e3ca5e3f55a77067f1ddfdd4b388318c67daaad0f3fc835dd5940c",
         arm64_linux:  "32892dd1415644a5d5ddf9ff3ff0a362ae8f33d93f35a6bbd01abbe520e3b8d9",
         x86_64_linux: "cfd667c3c11e5d8678bc2230a69553bd3941332fb163b201dca7187584440850"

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
