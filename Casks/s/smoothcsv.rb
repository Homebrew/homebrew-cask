cask "smoothcsv" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "3.27.0"
  sha256 arm:          "8ae47a9b78b0e545a706ed5df0c0714adafb27c4faaf71348a31b3a674ac0183",
         intel:        "8ae47a9b78b0e545a706ed5df0c0714adafb27c4faaf71348a31b3a674ac0183",
         arm64_linux:  "cafd0b22c6f8bc8b241ec6118117e69c83436579114fe8f875553840094305e4",
         x86_64_linux: "225d2887d785b5721c5d6f0126dc490ce763908b2ca72cc723d8b3a14fc467e7"

  on_macos do
    depends_on macos: :ventura

    app "SmoothCSV.app"
    binary "#{appdir}/SmoothCSV.app/Contents/MacOS/smoothcsv-cli", target: "smoothcsv"

    uninstall quit: "com.smoothcsv.desktop"

    zap trash: [
      "~/Library/Application Support/com.smoothcsv.desktop",
      "~/Library/Caches/com.smoothcsv.desktop",
      "~/Library/Logs/com.smoothcsv.desktop",
      "~/Library/WebKit/com.smoothcsv.desktop",
    ]
  end
  on_linux do
    app_image "SmoothCSV_#{version}_#{arch}.AppImage", target: "SmoothCSV.AppImage"

    zap trash: [
      "~/.cache/com.smoothcsv.desktop",
      "~/.config/com.smoothcsv.desktop",
      "~/.local/share/com.smoothcsv.desktop",
    ]
  end

  url "https://github.com/kohii/smoothcsv3/releases/download/v#{version}/SmoothCSV_#{version}_#{arch}.#{os}"
  name "SmoothCSV"
  desc "CSV editor"
  homepage "https://smoothcsv.com/"
end
