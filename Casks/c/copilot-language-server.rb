cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.5"
  sha256 arm:          "f43e366d62237c9337c5b84c5ce6d4425d9f159e772b28a142244b04bc06f255",
         intel:        "92a6cb51365f6619dbfd0a54f6b2ed2229748694f2ae154a306da698d7625f92",
         arm64_linux:  "9164888ead67f155ce62499c9b0e972072cebd09d080ce2de680fa1d5ab8b2fa",
         x86_64_linux: "255f14442e5a340319b29ef201472a59390db5a0c25cf7596c3e2400aa46f7cf"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
