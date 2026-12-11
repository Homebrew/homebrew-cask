cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.3"
  sha256 arm:   "7cc13b97e1271d8cdbc7c49f0ac00d8c70225da529cecb0fdd818cc60669242c",
         intel: "e82ed7f5bce2703cea7746c4cfc62850c7bf118bef6d33943a4e2fcb79f7604e"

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
