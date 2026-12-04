cask "wordcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.20.1"
  sha256 arm:          "7729c6a2e8bcdd959193f4ad31e5489b98eec1835996518d132fa83436f86d0f",
         intel:        "7729c6a2e8bcdd959193f4ad31e5489b98eec1835996518d132fa83436f86d0f",
         arm64_linux:  "195ae1f038d7aa84efd3458d765e7ff9f24ff6c7c1239194a2ccf261ca59e2b2",
         x86_64_linux: "4937537f356aac2b9948db95c91e33e6e64d50c4cbd9adf7f1afa088d77f4fc0"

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
