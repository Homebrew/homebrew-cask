cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.6"
  sha256 arm:   "215d6b75cb0042eb318923a6c18666a1f385c3dedd252d3cd28499e23756b11a",
         intel: "163a76181cb0f56ce70b070a24fe1181395c147370553d73be35bf07105d42c9"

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
