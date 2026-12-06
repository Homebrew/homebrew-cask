cask "mdhero" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "dmg", linux: "AppImage"

  version "0.2.11"
  sha256 arm:          "63cd2e13c3069ff25173e6283bd5ed26392fcea2293f15184c41a43f647eb1af",
         arm64_linux:  "8d975ceb7f2bc295b0f15a81cf1247117a5eacdf4c7f7f4f669876c268d43288",
         x86_64_linux: "50a2ab81688ce9beb4f84c826122b4cd79f4ebbeee4bac5b036b900392942f21"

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
