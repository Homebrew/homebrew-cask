cask "wordcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.20.0"
  sha256 arm:          "2718fc820d56e9f1a62dd1803a482f8f339a8068144abc4af779bc15c0f4cfbb",
         intel:        "2718fc820d56e9f1a62dd1803a482f8f339a8068144abc4af779bc15c0f4cfbb",
         arm64_linux:  "5b630603bc3d01e3da3c91219bbbf444af4683c1cead77805178d72be7c5021b",
         x86_64_linux: "c1c7f874ad6b4cdcffc62014eaf44f7f0b582963d96a6cdc35886cc45cc20741"

  on_macos do
    app "WordCraft.app"

    zap trash: "~/Library/Application Support/WordCraft"
  end
  on_linux do
    app_image "wordcraft-#{version}-linux-#{arch}.AppImage", target: "WordCraft.AppImage"

    zap trash: "~/.config/wordcraft"
  end

  url "https://github.com/storytold/wordcraft/releases/download/v#{version}/wordcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "WordCraft"
  desc "Word processor"
  homepage "https://github.com/storytold/wordcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
