cask "wordcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.20.2"
  sha256 arm:          "51e4acf47bb1bf7e52dddb92daab16624b34a36ffbd474a85c43243f9a907362",
         intel:        "51e4acf47bb1bf7e52dddb92daab16624b34a36ffbd474a85c43243f9a907362",
         arm64_linux:  "cbc851fd51869ee57a9d3f577bc36ea18dd1e567ce8b6fcba8a5ed815a117bb5",
         x86_64_linux: "d93a0786df18ccf1721329fb8f7ce6e8e5b55b69183030e2f807587cbea7f490"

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
