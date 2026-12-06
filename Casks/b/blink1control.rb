cask "blink1control" do
  # NOTE: "1" is not a version number, but an intrinsic part of the product name
  arch arm: "arm64", intel: "x64"
  url_end = on_system_conditional macos: "mac-#{arch}.dmg", linux: "linux-x86_64.AppImage"

  version "2.4.1"
  sha256 arm:          "0a415d6dd1e984f82691739b761139333334a5a618541d1c5691f813dfc39fb8",
         intel:        "019a81f577c7ff8e3d55529af926740201ab29845b099b16eb6610785c66feef",
         x86_64_linux: "ee935f021c36231595dc80a7bfc7954bc9d93b8a2e0a490a0f3de69382482538"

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
