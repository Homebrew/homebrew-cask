cask "elasticvue" do
  arch arm:   "aarch64",
       intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.2"
  sha256 arm:          "e0412ffec6855bc2a037116b0f144be7b5a94586426bf3942255e5d2c24ded7a",
         intel:        "aa0739f928fd9e14a05717d293e67537cf329f193725dd323dcf02b418867784",
         x86_64_linux: "706100925447ae10d2619d2cf08b5991bd3a3a13ec1f1381353e9e0a43fd6d51"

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
