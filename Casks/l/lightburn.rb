cask "lightburn" do
  version "2.2.02"
  sha256 "f8b11fbff4cffd0277185a55ee6b660167466f95ccc0c65440d0a6c2d7efc567"

  url "https://release.lightburnsoftware.com/LightBurn/Release/LightBurn-v#{version}/LightBurn.V#{version}.dmg"
  name "LightBurn"
  desc "Layout, editing, and control software for laser cutters"
  homepage "https://lightburnsoftware.com/"

  livecheck do
    url "https://release.lightburnsoftware.com/LightBurn/Release/latest/"
    regex(/href=.*?LightBurn[._-]V?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :ventura

  app "LightBurn.app"

  uninstall quit: "com.LightBurnSoftware.LightBurn"

  zap trash: [
        "~/Library/Preferences/com.LightBurnSoftware.LightBurn.plist",
        "~/Library/Preferences/LightBurn",
        "~/Library/Saved Application State/com.LightBurnSoftware.LightBurn.savedState",
      ],
      rmdir: "~/.LightBurn"
end
