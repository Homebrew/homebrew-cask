cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261218132852-cee9379f6f9a"
  sha256 arm:          "b4f1d451306847303aceb2f29a07f667e663c71e9dde19b6cd8e6155526b2a1a",
         intel:        "1d9e576d66aa6bcad259020d9bd4ec504040273bec14a0bb96da1ce815be71c0",
         arm64_linux:  "10504939766593f1c6020219c0a1bf3b1aabe5bd3ad6066af35d4fdae4df770e",
         x86_64_linux: "9e014ad1e05ba3f4c8c0b5baca84d467b6fd6d96f7308a823f4214fc04ad3d51"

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
