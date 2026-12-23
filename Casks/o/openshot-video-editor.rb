cask "openshot-video-editor" do
  os macos: "dmg", linux: "AppImage"

  version "4.3.0"
  sha256 arm:          "8d250eec15ce39630e3e01734ebc221604437ce8752bd54af5affeb47f42ba67",
         intel:        "8d250eec15ce39630e3e01734ebc221604437ce8752bd54af5affeb47f42ba67",
         x86_64_linux: "2d06badd0cfe969864f6d0597f70ddf4a8d0825d856158f951d17e2b81ca5d70"

  on_macos do
    app "OpenShot Video Editor.app"

    zap trash: [
      "~/.openshot_qt",
      "~/Library/Application Support/openshot",
      "~/Library/Preferences/openshot-qt.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "OpenShot-v#{version}-x86_64.AppImage", target: "OpenShot.AppImage"

    zap trash: "~/.openshot_qt"
  end

  url "https://github.com/OpenShot/openshot-qt/releases/download/v#{version}/OpenShot-v#{version}-x86_64.#{os}"
  name "OpenShot Video Editor"
  desc "Cross-platform video editor"
  homepage "https://openshot.org/"

  conflicts_with cask: "openshot-video-editor@daily"
end
