cask "helium-browser" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  file_sep = on_system_conditional macos: "_", linux: "-"
  url_end = on_system_conditional macos: "-macos.dmg", linux: ".AppImage"

  version "0.23.1.1"
  sha256 arm:          "acc5985fa2d15dc6f9605aa994259c58f63f844dbee126b3fdbb1f459c847255",
         intel:        "8972af9c40f079cc9616a9ec8f8900df05da0457436d3fd270ee032d71a803aa",
         arm64_linux:  "d1b9987e355ebf7d6b4593907282feb50e04dd21096f9235911d338b5a7edf58",
         x86_64_linux: "c278b105f170841402546022cd4c135d7cb17ec6df2e12bda2570771fc0cb0b6"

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
