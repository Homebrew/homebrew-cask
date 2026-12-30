cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.11"
  sha256 arm:   "baa584ba13891d35bfd90dddd5c220be6a64511ae4eaa4fbde3ee37e89574721",
         intel: "26e371076d91602fe475c8ab1379adfbf6f490c073feb9a093ef97f72a90a64e"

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
