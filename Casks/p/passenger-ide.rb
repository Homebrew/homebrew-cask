cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.4"
  sha256 arm:   "00ed47db71158f17c1682138ce3c9319c56ea109bc2c6b6888f19d6423f3dbd4",
         intel: "4dfba6fe780ce5a06e9020e931727886b0b0163f12b118310a7b8cc178d3d810"

  url "https://github.com/Zaneris/passenger/releases/download/v#{version}/Passenger-macos-#{arch}.dmg"
  name "Passenger"
  desc "IDE for C# and .NET"
  homepage "https://passenger-ide.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Passenger.app"
  binary "#{appdir}/Passenger.app/Contents/Resources/bin/passenger-ide"

  zap trash: [
    "~/Library/Application Support/Passenger",
    "~/Library/Preferences/io.github.zaneris.passenger.plist",
  ]
end
