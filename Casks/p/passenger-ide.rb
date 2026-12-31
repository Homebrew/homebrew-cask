cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.13"
  sha256 arm:   "808e30114d28d5a6988cfd96c539410a2a324319cdb529db2b6ccf5410fed5fb",
         intel: "8d0c8204c325ae8642be9d39d5a88b5bc0a801174e8a40cb0e30b92ac9bf679e"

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
