cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.5"
  sha256 arm:   "93e081c84202e32e20d5dedf668ffdf16971946099060317b02e94f52dbcf387",
         intel: "05f95860f1de5384565ffdee1798653707e7cf151a3c02e86112ab903106c499"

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
