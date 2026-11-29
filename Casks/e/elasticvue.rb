cask "elasticvue" do
  arch arm:   "aarch64",
       intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.0"
  sha256 arm:          "d7d5c0fb8611240d4bd6b2c924decb020aa741ece1616b66a4d437ea60718e27",
         intel:        "df17edce6ab1b5caee22013bbf008264bfe00f3827c8189feccb67b87e12edfc",
         x86_64_linux: "ca48c3e305e868674ab222ed7de37c4047e3dd4827166d3f37fd68c752a761e8"

  on_macos do
    app "elasticvue.app"

    zap trash: [
      "~/Library/Application Support/com.elasticvue.app",
      "~/Library/Caches/com.elasticvue.app",
      "~/Library/Caches/elasticvue",
      "~/Library/Preferences/elasticvue.plist",
      "~/Library/Saved Application State/com.elasticvue.app.savedState",
      "~/Library/WebKit/com.elasticvue.app",
      "~/Library/WebKit/elasticvue",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "elasticvue_#{version}_#{arch}.AppImage", target: "Elasticvue.AppImage"

    zap trash: "~/.local/share/com.elasticvue.app"
  end

  url "https://github.com/cars10/elasticvue/releases/download/v#{version}/elasticvue_#{version}_#{arch}.#{os}"
  name "Elasticvue"
  desc "Elasticsearch GUI"
  homepage "https://elasticvue.com/"

  auto_updates true
end
