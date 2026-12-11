cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.1"
  sha256 arm:          "ca41b04459b78bfac7834bf3b44253b070eefaa6ce71ba5a3ef52fc3d63e239d",
         intel:        "522774e685035c2c719ccb8c9fea8d4bda84dacbbf5f725155d15edea30e4f93",
         arm64_linux:  "100d33de378ed3872b90b896c6f5c809c8e26f59aebf43579f883e3db55b6a6f",
         x86_64_linux: "8855a1e1492370dac4ee014c0a1b5b9ccbdb4c79d722e930a972211f72e9b878"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
