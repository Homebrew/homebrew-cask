cask "helium-browser" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  file_sep = on_system_conditional macos: "_", linux: "-"
  url_end = on_system_conditional macos: "-macos.dmg", linux: ".AppImage"

  version "0.23.4.1"
  sha256 arm:          "58cfa73de95d0a0ee843680797baa93819bd82e33dff40a266162f550ef85337",
         intel:        "f824ecced3350b65df7c2a21e2259a63418dcfcc4097a6708ceb99be08648e41",
         arm64_linux:  "20ee7e574f5e4f8ca475f22d32fb5cef9c3136c5132ba36f09543c004156d9b4",
         x86_64_linux: "e99477eafdd4e6979c5cdc69651cca6a90468bd87b83c3e078a3ba295a03699b"

  on_macos do
    depends_on macos: :ventura

    app "Helium.app"

    zap trash: [
      "~/Library/Application Support/net.imput.helium",
      "~/Library/Caches/net.imput.helium",
      "~/Library/HTTPStorages/net.imput.helium",
      "~/Library/Preferences/net.imput.helium.plist",
    ]
  end
  on_linux do
    app_image "helium-#{version}-#{arch}.AppImage", target: "Helium.AppImage"

    zap trash: [
      "~/.cache/net.imput.helium",
      "~/.config/net.imput.helium",
    ]
  end

  url "https://github.com/imputnet/helium-#{os}/releases/download/#{version}/helium#{file_sep}#{version}#{file_sep}#{arch}#{url_end}"
  name "Helium"
  desc "Chromium-based web browser"
  homepage "https://helium.computer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
