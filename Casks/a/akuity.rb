cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261218033639-fa8e0956e389"
  sha256 arm:          "33274816e431e8e91742a485ce85150256a3a0771b88c79be389398d175fbec8",
         intel:        "08c6aba3c7d8cdb5037f6d348dfc4aa0d5a5f436fb58b99f7fc5cb44109ab6f7",
         arm64_linux:  "4d915f709cf37f7a1167784e8cf0013462a9f03ba4d9c10bb0145f5abca24bc0",
         x86_64_linux: "dfd36e0d34f8d87fd8143ad1fc91aa8a5ffa0b4cc2e4ad45e8690c82aa6a90a1"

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
