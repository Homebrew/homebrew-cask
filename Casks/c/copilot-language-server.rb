cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.4"
  sha256 arm:          "fcf410dbfca7e0d9371790b48566000409a1d8d6886f4ec84f38b4309a0fe956",
         intel:        "06e857f1e7377efdbc7d1e0fc3e52682b277c1ad70d6511b87e60046162ea0aa",
         arm64_linux:  "51846d2b6c553b1967e351e4adbc25ce17863f09cf76773fadef8d86fd96527c",
         x86_64_linux: "308245707e4062c11d45a5b3b7523a73bd1eca2b884d30555a91979205fc922e"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
