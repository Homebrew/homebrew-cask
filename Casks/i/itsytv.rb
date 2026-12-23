cask "itsytv" do
  version "2.0.0"
  sha256 "552ba8a89fa51ca84020da5f9a4a681b6b03300816cb056139195906d97582cb"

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
