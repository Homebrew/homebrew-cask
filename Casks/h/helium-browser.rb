cask "helium-browser" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  file_sep = on_system_conditional macos: "_", linux: "-"
  url_end = on_system_conditional macos: "-macos.dmg", linux: ".AppImage"

  version "0.22.6.1"
  sha256 arm:          "6ccfba8e629fe1457748c8404de64a920e5b094d5f83e2f19c58c8fdf26bc8d0",
         intel:        "da69da3746046e5a532120cf4ebc2156ef6c0c6f1bed844fd73eac62fcfd4933",
         arm64_linux:  "71631586d374964a085ae79012359eb9a65a297e2348826f67e6ecc908bdb9c3",
         x86_64_linux: "8a04c8148ff954dd3aa768b2eca15d9e2932b68bfcf1c57b40641e6d794170cf"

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
