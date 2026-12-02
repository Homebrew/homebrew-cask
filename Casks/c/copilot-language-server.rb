cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.576.0"
  sha256 arm:          "f3d8280c92d3c399c49596280f8011f96d85911c244270b6d4cc753baf537dc9",
         intel:        "46aa45cdcb568b689ddd8c4b22a6c090a6b2f1f84db2df076fb32a9505f2b8f6",
         arm64_linux:  "e725619e55ad7bc9261602ad916d4fae19b4bc0c960d7d70f2a9cd5e85ff1d07",
         x86_64_linux: "2ac4b9869fa6271e8104c86f1f248a4c550121da90ffa371eb9324bc9f8af768"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
