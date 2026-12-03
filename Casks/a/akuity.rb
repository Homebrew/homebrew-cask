cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261203034955-390e14d95296"
  sha256 arm:          "3634168a4da9ed7f3fa8f7105e9c16d745ac134cd7ded0baa7f40c963f1b2dda",
         intel:        "80fa85466b87983f1d5b77feb45320ba0ad35b4cc0d6e447f48a5cefdeecd938",
         arm64_linux:  "9ab89ffe36eaa56702123b684ebbceb32eaa485df91344a3907288eeacf7f3e3",
         x86_64_linux: "ebaaa28d4a15edbbf1d8f94af145bf4a0ad329069abd16442bc45f6a21fa3a68"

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
