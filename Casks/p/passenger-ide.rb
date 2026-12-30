cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.12"
  sha256 arm:   "dba8fb638f96741b5fad49b6f1e6a17ee1ed101a0b58db5715a073d38114c42c",
         intel: "a78945a7421ca118dfb1ee85f503aa86bfd4bd50cd34e3aa5f544bde7327462a"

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
