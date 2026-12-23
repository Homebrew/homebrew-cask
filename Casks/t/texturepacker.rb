cask "texturepacker" do
  version "9.1.0"
  sha256 "2ad430d187f910e0c5a163a400770a5f0f2027c65f54e86681dcbac8eb7249f4"

  url "https://www.codeandweb.com/download/texturepacker/#{version}/TexturePacker-#{version}.dmg"
  name "TexturePacker"
  desc "Game sprite sheet packer"
  homepage "https://www.codeandweb.com/texturepacker"

  livecheck do
    url "https://www.codeandweb.com/releases/TexturePacker/appcast-mac-release.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "TexturePacker.app"

  uninstall quit:   "de.code-and-web.TexturePacker",
            delete: "/usr/local/bin/TexturePacker"

  zap trash: [
    "~/Library/Caches/code-and-web.de/TexturePacker",
    "~/Library/Preferences/de.code-and-web.TexturePacker.plist",
    "~/Library/Saved Application State/de.code-and-web.TexturePacker.savedState",
  ]
end
