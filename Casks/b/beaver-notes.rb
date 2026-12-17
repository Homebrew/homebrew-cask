cask "beaver-notes" do
  arch arm: "-aarch64", intel: "-x86_64"
  url_end = on_system_conditional macos: "_universal.dmg", linux: "#{arch}.AppImage"
  name_start = on_system_conditional macos: "Beaver.Notes_", linux: "Beaver-Notes-"

  version "5.0.2"
  sha256 arm:          "ab755c927d5a54efb547bdb80ecb247c42b900a6d6d2f70117f0268e007d0f68",
         intel:        "ab755c927d5a54efb547bdb80ecb247c42b900a6d6d2f70117f0268e007d0f68",
         arm64_linux:  "041659128477d5edece2faf1949278c86a1b7194324b3848e345d61de9e781ad",
         x86_64_linux: "adcc4d94defb9a1b025d86e912c4f85bc21f4789916aac95d705e15b96eb6813"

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
