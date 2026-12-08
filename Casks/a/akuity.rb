cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261208092031-8cc038844735"
  sha256 arm:          "7f07443d165e517da4d68ecaa930a15de34355c542c9590ea30a2515345fe0bb",
         intel:        "e9300832c09b022a3a255c88a1f5ed8146700611736487e08f68ca0163b1b508",
         arm64_linux:  "c65c36a22ed1276a1107ea83f304e5c7e73bce45335f920c85eb6a85e0d9f973",
         x86_64_linux: "50ae617df0998019207dcffc323514b5e66e6b9f2def4908a829c4dc52dcf998"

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
