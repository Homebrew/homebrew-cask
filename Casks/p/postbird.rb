cask "postbird" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.9.3"
  sha256 arm:          "fc44cbc9a4715bfdc34e0105dd7a0e57398a6c3490c3ac3d6f8f79a888a74b52",
         intel:        "d302134434416c89bd0d17c4c8c654edc874e7dd5c783cb830c0d2f60954a5f1",
         arm64_linux:  "a07fd3c1893064ad3da2dd741714ab16cd2b565db04f75a9051e28941f9753f6",
         x86_64_linux: "11f7560bc6170b9bca3aee984c104897ac7c041c2ef4ddf0dc5dd06f1f818f48"

  on_macos do
    depends_on macos: :sonoma

    app "Postbird.app"

    uninstall launchctl: "application.org.paxa.postbird.*",
              quit:      "org.paxa.postbird"

    zap trash: [
      "~/Library/Application Support/org.paxa.postbird",
      "~/Library/Application Support/Postbird",
      "~/Library/Preferences/com.electron.postbird.plist",
      "~/Library/Preferences/org.paxa.postbird.plist",
      "~/Library/Saved Application State/com.electron.postbird.savedState",
      "~/Library/WebKit/org.paxa.postbird",
    ]
  end
  on_linux do
    app_image "Postbird-#{os}-#{arch}.#{url_end}", target: "Postbird.AppImage"

    zap trash: "~/.local/share/org.paxa.postbird"
  end

  url "https://github.com/Paxa/postbird/releases/download/v#{version}/Postbird-#{os}-#{arch}.#{url_end}"
  name "Postbird"
  desc "PostgreSQL GUI client"
  homepage "https://github.com/Paxa/postbird"

  auto_updates true
end
