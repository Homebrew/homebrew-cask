cask "elasticvue" do
  arch arm:   "aarch64",
       intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.1"
  sha256 arm:          "ead3641731c9e50883c4577f00098ea282183417030832c69084924728b15995",
         intel:        "728240acb3a9e2acacf5bc8eb6216646d13a5bbd1a2f7001f67da70e78efc5e9",
         x86_64_linux: "e7c31dbda7c3a077b1cd46c945daa03c94e99386e8bcca04d0959b9ee9e8443e"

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
