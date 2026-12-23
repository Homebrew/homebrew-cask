cask "chia" do
  arch arm: "-arm64"

  version "2.7.6"
  sha256 arm:   "3a8b14d9701eb212caf8cff6ea74b1d27175a92ca04fabe55f668a9227b88beb",
         intel: "baa0f464e26fed617c647e4eb25519c9df5a6d0b3177b5a1e04646f3f10f383c"

  url "https://github.com/Chia-Network/chia-blockchain/releases/download/#{version}/Chia-#{version}#{arch}.dmg"
  name "Chia Blockchain"
  desc "GUI Python implementation for the Chia blockchain"
  homepage "https://www.chia.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Chia.app"

  uninstall quit: "net.chia.blockchain"

  zap trash: [
    "~/.chia",
    "~/Library/Application Support/Chia Blockchain",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.chia.blockchain.sfl*",
    "~/Library/Caches/Chia Blockchain",
    "~/Library/Preferences/net.chia.blockchain.plist",
    "~/Library/Saved Application State/net.chia.blockchain.savedState",
  ]
end
