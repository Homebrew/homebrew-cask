cask "deckcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.21.0"
  sha256 arm:          "7f1dc6aa65dc8f5bce734c2b322a978c11e951830fd3d0ccf06d6b993ba31609",
         intel:        "7f1dc6aa65dc8f5bce734c2b322a978c11e951830fd3d0ccf06d6b993ba31609",
         arm64_linux:  "4e0adc19ac79ee6bdedaff5e1d1eed8a264292bdcb201b56e44d03bc5dd37b5b",
         x86_64_linux: "eb68ab12287e12c6d2ff9b2a8cd928a944f62e318762f8cc74d79037a24cddd3"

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
