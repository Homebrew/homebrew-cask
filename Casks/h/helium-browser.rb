cask "helium-browser" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  file_sep = on_system_conditional macos: "_", linux: "-"
  url_end = on_system_conditional macos: "-macos.dmg", linux: ".AppImage"

  version "0.23.3.1"
  sha256 arm:          "25379b7dbb9165b1a64bfb14387316b8562af947b1b7fea3413bbaf7b42e43a9",
         intel:        "e1dc1e89f237e0c26f181201f3bab67533774f4b6dee69f4f60aad4989b97b95",
         arm64_linux:  "9e6fe2bc6bd844d45e23f85534132ccfea6150d64e92a939fa6cda5be04f26a3",
         x86_64_linux: "d97c5f731d35ef1ec5d52ef0d5c12bc7c14590c82f59c2997591bc10a64eb7b4"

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
