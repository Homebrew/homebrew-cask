cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.10"
  sha256 arm:   "c77b170dcb3e6c5b3bdba6c249d25fdbf014759f4695506367cc10321025366c",
         intel: "e387de925a316de577f4c18a96bb10cd9b18b9e13300e3fa182a296d11369e7b"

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
