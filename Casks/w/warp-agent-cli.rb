cask "warp-agent-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.2026.12.30.08.15.stable_01"
  sha256 arm:          "bdc466926760d2972b20a5e8e06b9794a5e3bd36e193a564b386dc4e26d3c4dc",
         intel:        "9907c1b4d1eaac8620f807429e103f1c4a1b9fd35ecc950dd0a9d50bcf19fafc",
         arm64_linux:  "2d2eb289f5c3f5ec20258779ef68100c793744ba898a112f2c59b8ac6779545c",
         x86_64_linux: "a50a141275208c2d3201f82a465e6723865b6f52ef2fe1a93528782c141cc89b"

  on_macos do
    depends_on macos: :sonoma
  end

  url "https://releases.warp.dev/stable/v#{version}/tui/#{os}/#{arch}/warp-tui-stable-#{os}-#{arch}.tar.gz"
  name "Warp Agent CLI"
  desc "Agentic development environment for command-line workflows"
  homepage "https://www.warp.dev/agent-cli"

  livecheck do
    url "https://releases.warp.dev/channel_versions.json"
    strategy :json do |json|
      (json.dig("stable", "tui_version") || json.dig("stable", "version"))&.delete_prefix("v")
    end
  end

  binary "warp-tui-stable", target: "warp"

  zap trash: [
    "~/.local/bin/warp",
    "~/.warp",
    "~/Library/Logs/oz/warp.log*",
    "~/Library/Logs/warp-cli",
    "~/Library/Logs/warp.log*",
  ]
end
