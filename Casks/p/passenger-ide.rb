cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.14"
  sha256 arm:   "9e91e6699bac32b3c679bf0380a10d4de14aeb72c0be5f28fbb81169398dba6e",
         intel: "ecfc0074e368304a4a95615e6d34dca5068c1a283d3ab7201ddc95ef30162726"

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
