cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.16.6"
  sha256 arm:          "84c3d1ec8dfdc2fac60b76756ec0fadb545b56cc1664b98dea8318b7e970f122",
         intel:        "99dfc111f9e248ce998e409085b8d166900f7b3d56e5d4dcaf3572e1571de0fa",
         arm64_linux:  "74be1c7aa06def439e314fae6b340423b9f65183c79f9ad264da071e11abf184",
         x86_64_linux: "24481d5b5ce0961396a680b8640e6aa8251544ee0831fb2afb21e76bead8d0d5"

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
