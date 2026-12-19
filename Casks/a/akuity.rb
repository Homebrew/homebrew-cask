cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261219053314-a943f10a2b4f"
  sha256 arm:          "2fc6e0f256739048b243f8bb6a08bc0b5f768e9a0b5949c6c0ae4153c06815f8",
         intel:        "76db51dca307b95a3f94690df941ab08aa46d2eed16f7bf914d8d9399822ab74",
         arm64_linux:  "1739d088380bf9457d0d48e3b21a9d8833a72faa74a7cdb9e1dd8cbd59e0b097",
         x86_64_linux: "0b0a6e8338916db020a5baa6e3976337cf7be5ace6bff60b1b03b4e2b2507b0e"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
