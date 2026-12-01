cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261201124020-75764ccbbc29"
  sha256 arm:          "6e24abc65578fc7b1c18957f59b5c07402895ea972b7302f871d012cc135d598",
         intel:        "ec217cfc86c461fe1fc0f26058d103722cb269dce6d1e331b3f6d976e9effa00",
         arm64_linux:  "34645288a2a585ed540e9499153951ce15e624c90118111cfc86c0f1a597d6ca",
         x86_64_linux: "537452b20a59b0096a2f3b619cb0d8b0b2e6942533466882c28bfaacca23db45"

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
