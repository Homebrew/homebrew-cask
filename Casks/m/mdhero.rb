cask "mdhero" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "dmg", linux: "AppImage"

  version "0.2.12"
  sha256 arm:          "7478767ea4f0e4a62e90e4005fba1ef8debdbc23edb6f9af9081bd55f9e539d5",
         arm64_linux:  "4d31e5461fafc910deb2eb893a99397b406b7313f3f8bfc20e659bbf41904de6",
         x86_64_linux: "b4140c145bbf11818f20f4dc3702e510409701890ca85e794d3b9a2e4cee78ff"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :monterey

    app "MDHero.app"

    zap trash: [
      "~/Library/Application Scripts/com.mdhero.app.quicklook",
      "~/Library/Application Support/com.mdhero.app",
      "~/Library/Caches/com.mdhero.app",
      "~/Library/Containers/com.mdhero.app.quicklook",
      "~/Library/WebKit/com.mdhero.app",
    ]
  end
  on_linux do
    app_image "MDHero_#{version}_#{arch}.#{os}", target: "MDHero.AppImage"

    zap trash: [
      "~/.config/com.mdhero.app",
      "~/.local/share/com.mdhero.app",
    ]
  end

  url "https://github.com/vaibhav-kakde-in/mdhero/releases/download/v#{version}/MDHero_#{version}_#{arch}.#{os}"
  name "MDHero"
  desc "Markdown viewer and editor"
  homepage "https://mdhero.app/"
end
