cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261203101915-fd07cff5bcca"
  sha256 arm:          "ba1c4b5397c56050276e685ea10218308e3ba74596fe11dfa99f4f049420b93b",
         intel:        "7c3deeb94704f0a69f2186b8fe3c926b1f6690de9df5f8160dda6104c1746677",
         arm64_linux:  "5300c54708763ea67df362b1d0e062982ac663da00f17ff443015348e1a10efe",
         x86_64_linux: "c6321a4a415d79b05b68e71909444e0ce53f3e41b2e3c83744e5d64c24131ab8"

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
