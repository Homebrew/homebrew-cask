cask "itsytv" do
  version "1.11.1"
  sha256 "d12d640a80668e97639c02f8f9b2e3cb94abd5b2ddd793b1067d812552ec332c"

  url "https://github.com/nickustinov/itsytv-macos/releases/download/v#{version}/Itsytv-#{version}.dmg"
  name "Itsytv"
  desc "Menu bar app for controlling your Apple TV"
  homepage "https://itsytv.app/"

  depends_on macos: :sonoma

  app "Itsytv.app"

  zap trash: [
    "~/Library/Application Scripts/com.itsytv.app",
    "~/Library/Containers/com.itsytv.app",
  ]
end
