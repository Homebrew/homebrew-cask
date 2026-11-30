cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.25.0"
  sha256 arm:          "2ac9b649ddfa7ace594de600dfcac38aec3acee69ee1fd1c80e80023b45ef602",
         intel:        "2ac9b649ddfa7ace594de600dfcac38aec3acee69ee1fd1c80e80023b45ef602",
         arm64_linux:  "e19e15b085ccd2cef41683d0d4120c463013bf9efe4e3edfdb54bbaa0262b6df",
         x86_64_linux: "87e1fa9f292620ddf0e3a06ce7ef63a32a1a8435e9bb5eef5a9970b1a5d3e30d"

  on_macos do
    app "VectorCraft.app"

    zap trash: [
      "~/Library/Application Support/VectorCraft",
      "~/Library/Preferences/ai.storyteller.vectorcraft.plist",
    ]
  end
  on_linux do
    app_image "vectorcraft-#{version}-linux-#{arch}.AppImage", target: "VectorCraft.AppImage"

    zap trash: "~/.config/vectorcraft"
  end

  url "https://github.com/storytold/vectorcraft/releases/download/v#{version}/vectorcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "VectorCraft"
  desc "Vector editor"
  homepage "https://getartcraft.com/apps/vectorcraft"
end
