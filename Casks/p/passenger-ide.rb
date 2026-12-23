cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.8"
  sha256 arm:   "3c4e4f0c2315131bef877134cc56f55e4c8fc7180a72a0551091f0c365e3a07e",
         intel: "5c3ac5050769ade3e62e54cf5c62b53ded53bc9daa39ec98ea331eb21d70e736"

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
