cask "passenger-ide" do
  arch arm: "arm64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "4d283af34fae97e11eed33057d16fb5c3f378939ff2abdfc7bca2ceaf543c35c",
         intel: "82c6e48afb41c26b141afac36d5e2e688ff355bbfdd2f0c0fbe7892fafdd1e13"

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
