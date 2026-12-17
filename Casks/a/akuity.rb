cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261216212329-bdf69356115e"
  sha256 arm:          "f754991fc69e7d2998de18f136e009918ff68f9b8753ce188e4bbf5243597769",
         intel:        "2726ab052f2976a31e1087f3b3df4d47df400b84245ed591f67dfb1ceed18df8",
         arm64_linux:  "975ca714e231b670b029684e3db84cc765745f122bbf797ed8f436bdafce4347",
         x86_64_linux: "5f28181b69ad786d128e85a730e0b59502857db4200eeffe2e9a2e2eb7a0b746"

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
