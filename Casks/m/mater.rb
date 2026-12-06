cask "mater" do
  version "3.0.3"
  sha256 "2cdf2e07bb9df2ccc378991f9c5191390b560d9561a1b60da8a7231e19906a6e"

  url "https://github.com/jasonlong/mater/releases/download/v#{version}/Mater-v#{version}-macos.zip"
  name "Mater"
  desc "Menubar pomodoro app"
  homepage "https://github.com/jasonlong/mater"

  depends_on macos: :sonoma

  app "Mater.app"

  zap trash: [
    "~/Library/Application Support/mater",
    "~/Library/Preferences/com.electron.mater.plist",
    "~/Library/Saved Application State/com.electron.mater.savedState",
  ]
end
