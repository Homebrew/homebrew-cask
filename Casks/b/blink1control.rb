cask "blink1control" do
  # NOTE: "1" is not a version number, but an intrinsic part of the product name
  arch arm: "arm64", intel: "x64"
  url_end = on_system_conditional macos: "mac-#{arch}.dmg", linux: "linux-x86_64.AppImage"

  version "2.5.0"
  sha256 arm:          "85c86f509d35fc7adc52468b3876d721c6c962c628a9cf30e05dcaa14157fc92",
         intel:        "f81ae1c5836ab63fca0f1328537cd6093291fcd785e5015a7dfd259e4aadf76d",
         x86_64_linux: "125e4da84e0b2708993771ac3ab3d55f09712e9d97adbb1eede76b55ba684a55"

  on_macos do
    depends_on macos: :monterey

    app "Blink1Control#{version.major}.app"

    zap trash: [
      "~/Library/Application Support/Blink1Control#{version.major}",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.thingm.blink1control#{version.major}.sfl*",
      "~/Library/Logs/Blink1Control#{version.major}",
      "~/Library/Preferences/com.thingm.blink1control#{version.major}.plist",
      "~/Library/Saved Application State/com.thingm.blink1control#{version.major}.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Blink1Control#{version.major}-#{version}-linux-x86_64.AppImage",
              target: "Blink1Control#{version.major}.AppImage"

    zap trash: "~/.config/Blink1Control2"
  end

  url "https://github.com/todbot/Blink1Control2/releases/download/v#{version}/Blink1Control#{version.major}-#{version}-#{url_end}"
  name "Blink1Control"
  desc "Utility to control blink(1) USB RGB LED devices"
  homepage "https://blink1.thingm.com/"
end
