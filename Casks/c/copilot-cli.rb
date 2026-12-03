cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.120"
  sha256 arm:          "8e50fb20a0007b4a07267c1971a04e8823ee34d6074f4935c2489eb99a2e712e",
         intel:        "fcaf3ff6683799c319ddbd7ab654d393ef8fe074c324aeecbc9be181de210f20",
         arm64_linux:  "27e4f000935178f7e1fe5ac0fd226ff6000c307a427d3d66a933dd49e1ceb886",
         x86_64_linux: "f23515e7dca3b8c7f7a19836e24f73621b359eff0cb18218d998a07b6fceb96f"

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
