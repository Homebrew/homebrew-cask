cask "wordcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.22.0"
  sha256 arm:          "b5814da59156c426652a74c939b60f925cda56da71b61d594e28c1e625a9f437",
         intel:        "b5814da59156c426652a74c939b60f925cda56da71b61d594e28c1e625a9f437",
         arm64_linux:  "27e9f13bb8ff03725f22ea5412c4e0c85bcc8633eb2b832f4436d779646f4765",
         x86_64_linux: "976e2aef6a73c3729927cb514b82968ff16f1710932f8f2ded6cc97d3277dd7b"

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
