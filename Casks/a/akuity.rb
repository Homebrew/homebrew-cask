cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261220023312-8aace59cfaf4"
  sha256 arm:          "8d4b095e6539022a8f25733b5462d72bc8adba772901ea361cc7ad6195d28f13",
         intel:        "ffc4409166283fd010df733e2b4198dfdaf26ba7e407990e6ad7f60eb6d935ad",
         arm64_linux:  "3066a3cf758ad37f5ed1648f2476da36e338b3751d25c5f9b87f525c872fa09b",
         x86_64_linux: "24a2fbe5038df922d9817a7e674e6d2e2c6a2954454573c75bec5aa57a8194db"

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
