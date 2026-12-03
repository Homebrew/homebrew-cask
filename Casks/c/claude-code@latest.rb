cask "claude-code@latest" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.336"
  sha256 arm:          "5ff7d132ea6b4c7bed79e6d51d617585a7e3dd24b69bec55904fbed685e47772",
         intel:        "70fb2fab2743f6a33f3dc2a87161caf87d4388a80b5a62dcbb31623aa68d9a1f",
         arm64_linux:  "5b207a0c4799f8bc968e43015ea783449df6467bd5b4e44b565d199afaad1267",
         x86_64_linux: "5d3404165dbce2799e52375361a3704151c927cdb1c7d2b42ec7847aa21f26da"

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
