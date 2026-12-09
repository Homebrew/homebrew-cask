cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.579.0"
  sha256 arm:          "f7d9935ff3e6f22ae8d0856860eb205750efe150df6606459e395804c64f82fe",
         intel:        "8d9cb453d92d369753d55704cff098c8aea945947117edf1f860f55507931585",
         arm64_linux:  "f5643476f39cdb355cc4ab1d9a057fde058ddbd7f478358c1ccc0caa2c52ddf1",
         x86_64_linux: "cb5d6588252daf545c1fc9d3b203a6335d488e4c5ee19498ef5c2083ef92d8d4"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
