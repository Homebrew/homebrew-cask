cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.9"
  sha256 arm:   "b3fcc6c5c66a66651620c2e73e6d69cc14980c0657d67271caabfc260a550032",
         intel: "1dfc5573a1b7e71a38bd278d4d9711af4db8566b271e2b6c17875358aed0aee0"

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
