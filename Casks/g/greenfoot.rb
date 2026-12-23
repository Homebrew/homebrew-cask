cask "greenfoot" do
  arch arm: "aarch64", intel: "x64"

  version "4.0.0"
  sha256 arm:   "9141305657cb161d2bba9250432492774540921906426a5d9682579bd8a38a7f",
         intel: "5036b2da25b123fe840af52608852e361e7db595456c7213865b8626b03da4fe"

  url "https://github.com/k-pet-group/BlueJ-Greenfoot/releases/download/GREENFOOT-RELEASE-#{version}/Greenfoot-mac-#{arch}-#{version}.dmg"
  name "Greenfoot"
  desc "Teach object orientation with Java"
  homepage "https://www.greenfoot.org/home"

  livecheck do
    url "https://www.greenfoot.org/download"
    regex(/Version:\s*(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "Greenfoot.app"

  zap trash: [
    "~/Library/Preferences/org.greenfoot",
    "~/Library/Preferences/org.greenfoot.plist",
    "~/Library/Saved Application State/org.greenfoot.Greenfoot.savedState",
  ]
end
