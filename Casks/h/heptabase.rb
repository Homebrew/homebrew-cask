cask "heptabase" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "1.120.2"
  sha256 arm:          "e870950951fceeafdea180685e53fecfa3ed53a5340e7ecab3c9079d1ddda63f",
         intel:        "468aa1022fc252f64672b2c12a8b86388a0c4ae0bb23ad566af109816bfce737",
         x86_64_linux: "b1fdaeb929c5e7880b33d0fba51d1d5cc8aced5fb40792d590f1cbb0c517e18b"

  on_macos do
    depends_on macos: :monterey

    app "Heptabase.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.projectmeta.projectmeta.sfl*",
      "~/Library/Preferences/app.projectmeta.projectmeta.plist",
      "~/Library/Saved Application State/app.projectmeta.projectmeta.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Heptabase-#{version}.AppImage", target: "Heptabase.AppImage"

    zap trash: "~/.config/project-meta"
  end

  url "https://github.com/heptameta/project-meta/releases/download/v#{version}/Heptabase-#{version}#{os}"
  name "Hepta"
  desc "Note-taking tool for visual learning"
  homepage "https://heptabase.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
