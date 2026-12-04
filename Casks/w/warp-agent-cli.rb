cask "warp-agent-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.2026.12.02.08.21.stable_02"
  sha256 arm:          "1e6283989374c9088a849dc11e05bfd1f216e1a46a445851363227430a4a5bfa",
         intel:        "b6e509ef3ceb2f242a99cb0ded1137a853d3c9bbbed79c2736d0c1353530dd53",
         arm64_linux:  "8411cb86a6963a5ba9b8969ce1f8dcceb42181441d83a4264a32f9fee97ccfcf",
         x86_64_linux: "8c7315185b86bca85e66bd9f851fd3e98810770208d68c4ee690ea9f96578853"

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
