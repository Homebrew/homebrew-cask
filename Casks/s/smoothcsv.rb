cask "smoothcsv" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "3.27.2"
  sha256 arm:          "e7f7c2beb498255e1c930ebfc4eb7b9ecd43aa048bcd65c8455c645f9ed960a2",
         intel:        "e7f7c2beb498255e1c930ebfc4eb7b9ecd43aa048bcd65c8455c645f9ed960a2",
         arm64_linux:  "798a73e4ac67a03ba845c3d058b8202eddf00db50bca3aa0d8b1c88b25c27544",
         x86_64_linux: "d776b47ab9cab183f35fd354f0e419f832249068e76c3c75844076b3b53bd5f9"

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
