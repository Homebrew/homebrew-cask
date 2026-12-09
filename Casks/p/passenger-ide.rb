cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "ec24ce05042fdf6acad8fcb67daa11cfb5bde7e1aaa10eef3055e770a14e448f",
         intel: "582088b0da4902af34186a1bb7e494ce18cf40e444f557d68389fb907102e9b9"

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
