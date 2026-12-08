cask "copilot-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.123"
  sha256 arm:          "0336aa28b5e8b7be070deeb7b6f56e483346aa8a0bca1a624386456669fc00ff",
         intel:        "6f5c52598bdd91f38bf76dec53c1787ee1efefe84ee903f2725a2604c104eceb",
         arm64_linux:  "cb0fd49a801a577c86ddc5bf860f428d128f18a1cb9e86c580f45751235d274c",
         x86_64_linux: "bf75bd960dc6e33b8293bc838bf70e0425d63e1f8ff8b8dae8cde00e24b3f103"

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
