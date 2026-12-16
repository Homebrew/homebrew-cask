cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.7"
  sha256 arm:   "ede6d8aead86b345790394b874ab1a33185c1d77ab23fc0e920b22f28ba0bb4e",
         intel: "b5de979b2271ae332f841863b0572632645676ae2e6dfbd648ab355545b87ff6"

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
