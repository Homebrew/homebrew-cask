cask "camswitch" do
  version "1.0,111"
  sha256 "a774fa18ea67774fd2148cdf2f0edf21a7d2f6a1c0624c96638ebc402c528715"

  url "https://download.camswitch.app/CamSwitch-#{version.csv.first}-#{version.csv.second}.dmg"
  name "CamSwitch"
  desc "Multi-camera studio for recording, switching and streaming"
  homepage "https://camswitch.app/"

  livecheck do
    url "https://camswitch.app/version.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "CamSwitch.app"

  zap trash: "~/Library/Preferences/com.curateit.CamSwitch.plist"
end
