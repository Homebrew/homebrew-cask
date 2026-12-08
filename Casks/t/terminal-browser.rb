cask "terminal-browser" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.19.0"
  sha256 arm:          "ea489bb64aa1b90edbe32b263e8f7ecc9da0e0fda38e200aa7efdb3c436b6e34",
         intel:        "e8fc0d1a0bedfd26ba4d96267eab0c93bdf5436a73803be94551af1bff776c1e",
         arm64_linux:  "3788d15c0c80c9db25e0acc4532a7f250b0c692079a8c9aaa517c4bf2d2d644f",
         x86_64_linux: "9244661b7905c52df1d54a7b1e8647b316ac81e3173c8b2971b6579772d1da7b"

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
