cask "warp-agent-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.2026.12.09.08.19.stable_01"
  sha256 arm:          "fc72e36fe5118699139be45f42fc9bc94f0e59e2f39b871568a0ecf6a665e1ed",
         intel:        "f715c9f31d0bd98902dab159f66cbd79dbb663b05fd256234f45744a7e68ed48",
         arm64_linux:  "756085f6d9666f04b387a2311a66aa4dc930b2bbdb83690b068c6064b65da730",
         x86_64_linux: "affc7cd56018dbf94641b337ffc3c6a175a48fb6750a42fc473ff29e089cd73f"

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
