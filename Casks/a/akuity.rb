cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261214184222-1769c1265615"
  sha256 arm:          "ee14da1df24e067de0c8379461fb0d509f0f22c59d0fd9e07960cec5acdbd5cb",
         intel:        "201aef8ce9949ef7a29a86ce803dee0529cf090337abcd9677ea1a1a9c75f309",
         arm64_linux:  "ec565b5cbb2999ffada407217864dca062b47cb9f6044c6c3880727149b2e38c",
         x86_64_linux: "1b282c0c23ebe9c3f0c334ab05d11af69a6f6a934fb2032d30b931e7a7a43f65"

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
