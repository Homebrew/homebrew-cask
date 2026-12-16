cask "inputconfig" do
  version "1.12"
  sha256 "6b733953a94b5f70627ca25c912e06e98e6f7b683e838164d88c81f133666637"

  url "https://github.com/ryleighnewman/InputConfig/releases/download/#{version}-48/InputConfig-#{version}.zip"
  name "InputConfig"
  desc "Input mapper for game controllers, keyboards, mice and MIDI devices"
  homepage "https://inputconfig.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "InputConfig.app"

  zap trash: [
    "~/Library/Application Scripts/com.inputconfig.app",
    "~/Library/Containers/com.inputconfig.app",
    "~/Library/Preferences/com.inputconfig.app.plist",
  ]
end
