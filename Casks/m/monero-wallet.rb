cask "monero-wallet" do
  arch arm: "armv8", intel: "x64"
  livecheck_folder = on_arch_conditional arm: "arm8", intel: "64"

  version "0.18.5.5"
  sha256 arm:   "a11f5ad23d4d68f2abd94eff9a00e637dd3c43d23a87c6f96389f9f126e38393",
         intel: "066b0816cb3164cd9c2bc9b196872cafda17c036c890144f9abdb00e8b166e0c"

  url "https://downloads.getmonero.org/gui/monero-gui-mac-#{arch}-v#{version}.dmg"
  name "Monero Wallet"
  desc "Untraceable cryptocurrency wallet"
  homepage "https://getmonero.org/"

  livecheck do
    url "https://downloads.getmonero.org/gui/mac#{livecheck_folder}"
    strategy :header_match
  end

  depends_on macos: :ventura

  app "monero-wallet-gui.app"

  uninstall quit: "org.monero-project.monero-wallet-gui"

  zap trash: [
    "~/.bitmonero",
    "~/Library/Logs/monero-wallet-gui.log",
    "~/Library/Preferences/org.getmonero.monero-core.plist",
    "~/Library/Preferences/org.monero-project.monero-wallet-gui.plist",
    "~/Library/Saved Application State/com.yourcompany.monero-wallet-gui.savedState",
    "~/Library/Saved Application State/org.monero-project.monero-wallet-gui.savedState",
    "~/Monero",
  ]
end
