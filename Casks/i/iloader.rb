cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.3"
  sha256 arm:          "790f64ce5143d65e2d11b73dd2f625320dce8d8103923ff05438a85261c04a4b",
         intel:        "790f64ce5143d65e2d11b73dd2f625320dce8d8103923ff05438a85261c04a4b",
         arm64_linux:  "5e66f656081393aec267d66ffb39234d81f8d7bd25ab2079fe738f0dbce4901b",
         x86_64_linux: "7dabe62de9095e899767d2a4331887c17e6914757644de8696c863d7f527459c"

  on_macos do
    auto_updates true

    app "iloader.app"

    zap trash: [
      "~/Library/Application Support/me.nabdev.iloader",
      "~/Library/Caches/me.nabdev.iloader",
      "~/Library/WebKit/me.nabdev.iloader",
    ]
  end
  on_linux do
    app_image "iloader-linux-#{arch}.AppImage", target: "iloader.AppImage"

    zap trash: "~/.local/share/me.nabdev.iloader"
  end

  url "https://github.com/nab138/iloader/releases/download/v#{version}/#{os}"
  name "iloader"
  desc "iOS Sideloading Companion"
  homepage "https://iloader.app/"
end
