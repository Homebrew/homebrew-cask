cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.118"
  sha256 arm:          "f7368a2a2142b174a5d9cc8b400aff124032a03399fcd19ae0379ec9e8c3ca9e",
         intel:        "d8617301841898519ab6c7501cf46956a6e6a003178a82d1d2918a93a150447a",
         arm64_linux:  "1b61f524955f48a1dd1f7dd5d4a50483d24f21904e3a95e60df3a0be318eeb6c",
         x86_64_linux: "71d6821a726f2ed911a5faecf5f8b26e9a288a6d31a8d6dfeae404177c3a33d7"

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
