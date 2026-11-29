cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.16.4"
  sha256 arm:          "b556db95ed26307abeea8eaedd5f36e6b0bb015a43d7c17442fec295dd69d595",
         intel:        "d606a84bfa1eb942db6a3a30f40de6cb531b53eca13ca3ad386cfd91e9755e84",
         arm64_linux:  "fe6b8f056aeb864822e4946ac1b6941fba8bf17cdb001ef5ad19127bc4772d30",
         x86_64_linux: "8a2e6618e389c9f7de0c8712b3bfc4aede679fab95c7e80bb6f3ffea49413b96"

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
