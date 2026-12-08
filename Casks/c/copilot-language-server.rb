cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.578.0"
  sha256 arm:          "845c8a55de6ecb52a94991dd6469f595393a440d9eb64e7e0a43e0c874322154",
         intel:        "86ed8f38213d007b68f313a6af55f154bb9d9b0eeac647cefd577b6e0eb136bf",
         arm64_linux:  "32a3440818ad8bb5385a2de3d52e8726636f126a15cbb139245573e79e5061e5",
         x86_64_linux: "17da79a64393066467c0c5743dbb555304ec761cca5b24eb3863736da4bf3862"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
