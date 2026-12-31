cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.20.0"
  sha256 arm:          "13772f67803ac73d9567b3925b9c61b6c976b5de700ba877de075d283aed4858",
         intel:        "aa71e8c3829b9af17ab7508131e7883c16e42ecfc9ef308b5edab5d2017002e9",
         arm64_linux:  "f9657b30120ff0bc7927d2302b4bece80e06550c30853657e39ee0b774617438",
         x86_64_linux: "745c2ae5ec2cf67e4319ebda32eb4b5c04279a30c085f6124e2c9f967af5ecd5"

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
