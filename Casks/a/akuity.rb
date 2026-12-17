cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261217143949-db619c1d5277"
  sha256 arm:          "78603f5f09db25fffc95eeccf00b3e4a06873ecc43c8eeeb4c19d15bdbe5e10b",
         intel:        "4040d70c29811a3bb415fa72bc88a1c1c22205e90da69e2a1c36c6ec6b6c828b",
         arm64_linux:  "63707c82e711a26cbdfad7f08f227082be8577abae504d580177cd1680d9d9de",
         x86_64_linux: "79f0f19f2994002eeff06454f9e30a5753eba211bd29101e5b485e83fe03598d"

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
