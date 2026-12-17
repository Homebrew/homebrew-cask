cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.581.0"
  sha256 arm:          "6dc479f9bb2ccb4ca03601053aa80157e976b3c4f85f7d85f21b81b39e014876",
         intel:        "58cba9bcedf717a3cfc145ae7acbc54127afd08b9ef7b39f543c171a822c5e11",
         arm64_linux:  "37dae7fdea1232db2aa325aaa4f6c693e926a95bedd26c5c3cd03d82e7c31268",
         x86_64_linux: "0cc9041006319716ae1dc7d3f0e9831565120a0026fd8b6f8e6a6086e05f1158"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
