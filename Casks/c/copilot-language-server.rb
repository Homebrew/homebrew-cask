cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.0"
  sha256 arm:          "bf8e7ffb6723b8fe3ac11ff125912fe7444a8d7ac341e1b7792d1c3b1baa0729",
         intel:        "de1418e210472efb1fe4a4e4d2934b5e3de7012c379a201b9c86b46b36d48368",
         arm64_linux:  "d8a33fc4ea0d47ebb6ae934f172c7ef850ef829cff37c84f213a9038d42947e3",
         x86_64_linux: "2c94911b7d9f0991fdfe6f375c93a679cb4833cee0bb1005b55261037628c389"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
