cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261221171926-1f3dd905ae1a"
  sha256 arm:          "b2b6a28d08c943902db651bbf9b6347b8abfef52a963980598b7e332c5c6743c",
         intel:        "fbca086bdc055b328c1db6d32032d79d2eaeda68f4afe4b50b0e5b5a293d400d",
         arm64_linux:  "a2ee4c64faacd410e8ea426fed4165e7575488400945be8226d6e60b8426bd36",
         x86_64_linux: "dabb3adce3d1d82ea99aa7b556feb752f002258b8b770ed828b595c3916bff8e"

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
