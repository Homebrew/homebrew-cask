cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261224003750-7ffd8281b382"
  sha256 arm:          "3dd064eb2dfdfeab087411d5811c5de21e3b388955b6226b337b5cde39936b22",
         intel:        "1c5bee30fa24b306a5bb47af29c886a83833daabd2369bae83a3189909fce7aa",
         arm64_linux:  "6b2a5cce274cec3dd0295200954754e2778d99f891095fb26d15d845c5c9ac9f",
         x86_64_linux: "69f7ecb61be64215a0a40482bfddc3c36df20a02e1b2b61bb62b1f962798dfd5"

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
