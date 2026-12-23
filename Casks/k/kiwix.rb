cask "kiwix" do
  version "3.20.0"
  sha256 "23d8edac80086c0b98a67c0b90e904c507358411217aacfe6abcb0ef8bbe1ff2"

  url "https://download.kiwix.org/release/kiwix-macos/kiwix-macos_#{version}.dmg"
  name "Kiwix"
  desc "App providing offline access to Wikipedia and many other web sites"
  homepage "https://www.kiwix.org/"

  livecheck do
    url "https://download.kiwix.org/release/kiwix-desktop-macos/kiwix-desktop-macos.dmg"
    strategy :header_match
  end

  depends_on macos: :sonoma

  app "Kiwix.app"

  zap trash: [
    "~/Library/Application Scripts/Kiwix",
    "~/Library/Application Scripts/self.Kiwix",
    "~/Library/Containers/self.kiwix",
  ]
end
