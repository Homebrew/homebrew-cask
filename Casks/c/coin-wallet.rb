cask "coin-wallet" do
  version "6.34.0"
  sha256 "b11c4417ee27bd9d3dcefc31697b96e2f847091ebe441468d8680e9b64f19c1f"

  url "https://github.com/CoinSpace/CoinSpace/releases/download/v#{version}/Coin.Wallet.dmg"
  name "Coin Wallet"
  desc "Digital currency wallet"
  homepage "https://coin.space/"

  livecheck do
    url "https://coin.space/api/v4/update/mac/x64/v0.0.0"
    strategy :json do |json|
      json["version"]&.sub("v", "")
    end
  end

  auto_updates true
  depends_on :macos

  app "Coin Wallet.app"

  uninstall quit: "com.coinspace.wallet"

  zap trash: [
    "~/Library/Application Support/Coin Wallet",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.coinspace.wallet.sfl*",
    "~/Library/Caches/com.coinspace.wallet*",
    "~/Library/HTTPStorages/com.coinspace.wallet",
    "~/Library/Logs/Coin Wallet",
    "~/Library/Preferences/ByHost/com.coinspace.wallet.*.plist",
    "~/Library/Preferences/com.coinspace.wallet*.plist",
    "~/Library/Saved Application State/com.coinspace.wallet.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
