cask "helium-browser" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  file_sep = on_system_conditional macos: "_", linux: "-"
  url_end = on_system_conditional macos: "-macos.dmg", linux: ".AppImage"

  version "0.22.7.1"
  sha256 arm:          "a43cbb1cfd4e8a2702a90fcef36ea37159f8ed7e450a0f87723baee701d9f983",
         intel:        "9503476748341b336fe96be89e02cbc9e3efc18cb3f54d2c47b1bdd2c3c16194",
         arm64_linux:  "8b479caddf5b08d82c2307cc5ebf4309cd1c1d2051b88b811d6c3b9833f685f3",
         x86_64_linux: "de3ef9c372c6e69dde40ced25bc786ff3d3f1e63038c4941178c070d8aac703f"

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
