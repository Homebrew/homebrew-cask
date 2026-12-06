cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "f229e564291dec419b122984611c874fb899afca079d0235f445f3c36f9a0133",
         intel: "8dfb7d5ab649ed536be07c7b3aab2bd5a6292b574204c8ebf8c8f5d7ec3fffe0"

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
