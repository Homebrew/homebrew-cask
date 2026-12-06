cask "coderabbit" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.9.8"
  sha256 arm:          "9181f07946b9e820b1f97c1e19400d8e63891801567adac36612ae8efe5fa1e7",
         intel:        "4a9e9a0c0617f9a1f673f73aa50509a391eac4ecc44aa9625d9aa872ee1724e0",
         arm64_linux:  "83c84383469ca77612c41c89b01d2eb6d356b9743922a9a0183d382a1b34daa4",
         x86_64_linux: "35d726eb827d26fa9efc002f3e20337a067d268b27379a93612dffd166e66885"

  url "https://cli.coderabbit.ai/releases/#{version}/coderabbit-#{os}-#{arch}.zip"
  name "CodeRabbit"
  desc "AI code review CLI"
  homepage "https://www.coderabbit.ai/cli"

  livecheck do
    url "https://cli.coderabbit.ai/releases/latest/VERSION"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "coderabbit"

  zap trash: "~/.coderabbit"
end
