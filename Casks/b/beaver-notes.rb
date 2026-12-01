cask "beaver-notes" do
  arch arm: "-aarch64", intel: "-x86_64"
  url_end = on_system_conditional macos: "_universal.dmg", linux: "#{arch}.AppImage"
  name_start = on_system_conditional macos: "Beaver.Notes_", linux: "Beaver-Notes-"

  version "5.0.1"
  sha256 arm:          "689eabc198121d61fe0b4f4d35d7ea77e9f67ad198242fec5ea750e153bb8e27",
         intel:        "689eabc198121d61fe0b4f4d35d7ea77e9f67ad198242fec5ea750e153bb8e27",
         arm64_linux:  "bcd6e017abe9fc45bd1075e4a425c18acfab8363c6c7cd8cba5a73c364f7879c",
         x86_64_linux: "375a991663fc77f4d0acc07774f033d95d0e71e098eaa00697bef8577383df7e"

  on_macos do
    depends_on macos: :monterey

    app "Beaver Notes.app"

    zap trash: [
      "~/Library/Application Support/com.beavernotes.beaver-notes",
      "~/Library/Caches/com.beavernotes.beaver-notes",
      "~/Library/Caches/com.danielerolli.beaver-notes",
      "~/Library/Logs/com.beavernotes.beaver-notes",
      "~/Library/Preferences/com.danielerolli.beaver-notes.plist",
      "~/Library/Saved Application State/com.danielerolli.beaver-notes.savedState",
      "~/Library/WebKit/com.beavernotes.beaver-notes",
    ]
  end
  on_linux do
    app_image "Beaver-Notes-#{version}#{arch}.AppImage", target: "Beaver Notes.AppImage"

    zap trash: "~/.config/Beaver Notes"
  end

  url "https://github.com/Beaver-Notes/Beaver-Notes/releases/download/v#{version}/#{name_start}#{version}#{url_end}"
  name "Beaver Notes"
  desc "Privacy-focused note-taking app"
  homepage "https://beavernotes.com/"
end
