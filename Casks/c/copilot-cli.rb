cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.129"
  sha256 arm:          "27bfe735803d9b3aabfe1d56a56467e25b651314219c57f7c4657742d6cf1397",
         intel:        "43244295147a8cd36826374d5869d2b81bbf54feab27632fc54ac0dc0c6dc4db",
         arm64_linux:  "cf54443fc1a324fa72eb1a5a94f22f622252b54bf43af7c9d8e892f155ea6701",
         x86_64_linux: "b505a3226876543e5f24a20fe00916b80ece8d349a78e7ab6d37dcb368bddf87"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  conflicts_with cask: "copilot-cli@prerelease"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
