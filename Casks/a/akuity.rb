cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261214061507-b8acde47c7a9"
  sha256 arm:          "000a4b64af15d85f77c00442d5c933353ae56e88030e372b01e13415901b8437",
         intel:        "ce5fff18787459addc38fb185f35e2af7b4d85336de3cc1f9df7c611afe9e29f",
         arm64_linux:  "b83af99db181d224d54405a48f11215d7ea40187f40876cf8b8f259bbc8bdaee",
         x86_64_linux: "5e64f24da18a3b6d94ed5194fcc84cbdf9f3d7674bb1569b3f2a9c9894aa76ab"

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
