cask "deckcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.20.0"
  sha256 arm:          "e820ee8f0d4cf938de1e759607a45e6361111c938eca1491c796d5825d6ead86",
         intel:        "e820ee8f0d4cf938de1e759607a45e6361111c938eca1491c796d5825d6ead86",
         arm64_linux:  "c56caa0b4f183a27f5efa0168a446faacb47867f5cb153ae709fdbdc2e771f46",
         x86_64_linux: "55343fb3b2dcb1ffca35623b0f8321cdee59639edfad2c66a30bfba960058ed0"

  on_macos do
    app "DeckCraft.app"

    zap trash: "~/Library/Application Support/DeckCraft"
  end
  on_linux do
    app_image "deckcraft-#{version}-linux-#{arch}.AppImage", target: "DeckCraft.AppImage"

    zap trash: "~/.config/deckcraft"
  end

  url "https://github.com/storytold/deckcraft/releases/download/v#{version}/deckcraft-#{version}-#{url_end}"
  name "DeckCraft"
  desc "Presentation editor"
  homepage "https://github.com/storytold/deckcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
