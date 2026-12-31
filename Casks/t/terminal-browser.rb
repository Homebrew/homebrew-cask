cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.20.1"
  sha256 arm:          "d4e4eccdbcdc638d052bf12704836b18e109c0f783af226e8a8557a064ee441e",
         intel:        "f99712cfe17468949b6977dd80621272283233bdc3c1c246b759b805960769d2",
         arm64_linux:  "7b202fd44dd192998792fc4ee1d6b1eb1209ec067f1d58c2a2646c8920e7770b",
         x86_64_linux: "e0c5fdca3ccae7f3ee70bcf04b2752f51bb283bdf1807abaf202a133d05da193"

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
