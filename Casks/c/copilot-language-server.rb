cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.2"
  sha256 arm:          "c73ddba4385b4158831557babf9118c97c1959c9c4439acddce1e6d6ab83b80a",
         intel:        "8b3a11c4059d99d3264cbe2b1155446f4e43d6f68a6f90c5f26e18ca0f8da7d6",
         arm64_linux:  "3d4679d2f4fc75cdf6403c07ed4915609dc3b471532a5d351b38eba5194a36e8",
         x86_64_linux: "a2f2633e8d7bd83c585fa39dc0ce8cd47053f74774b6748807f0542c9dc1d043"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
