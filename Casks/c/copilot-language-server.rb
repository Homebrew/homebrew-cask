cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.582.0"
  sha256 arm:          "fb6a6177d86c4450e441b32e5479d459cba739271af0855b595835f743b3fa25",
         intel:        "e9e8b743ac7975da43bac527af5cb0029b7526f20c4ef8c996cf7e90a6f68afc",
         arm64_linux:  "e1b9e2f95b5b0fa693760ee3e38268d969efd9216044683b62b4bd96ab76a6ec",
         x86_64_linux: "06424598e27dd48b688efd9b0637df7854c82ac3f0fd7a6d97039d5daaa797b9"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
