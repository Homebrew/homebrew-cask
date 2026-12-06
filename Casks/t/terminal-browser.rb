cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.16.7"
  sha256 arm:          "63d95190833af3d0a6e57f82643ce5bcf6dbddb152afa74d6f288ad6ba80f547",
         intel:        "2cc8460ac3ae7daa81f014663f89b9f0752da015d06c4f93961b378db07f3451",
         arm64_linux:  "25270775e7af08cbee2f1024fdfa85f6520a04a3ecd55754eae6439a39cfc0ae",
         x86_64_linux: "393d17fdaaab2f257fb865f3f3d33e8223772af503a69567903039da131e25b2"

  url "https://terminal-browser.sh/install/dl/stable/v#{version}/terminal-browser-#{os}-#{arch}.tar.gz"
  name "terminal-browser"
  desc "Terminal-based web browser"
  homepage "https://terminal-browser.com/"

  livecheck do
    url "https://terminal-browser.sh/install/latest.json"
    strategy :json do |json|
      json["version"]&.delete_prefix("v")
    end
  end

  binary "terminal-browser/bin/terminal-browser"

  zap trash: [
    "~/.agents/skills/terminal-browser",
    "~/.cache/terminal-browser-*",
    "~/.claude/skills/terminal-browser",
    "~/.codex/skills/terminal-browser",
    "~/.cursor/skills/terminal-browser",
    "~/.gemini/skills/terminal-browser",
    "~/.local/share/terminal-browser-*",
    "~/.local/state/terminal-browser",
    "~/.local/state/terminal-browser-*",
  ]
end
