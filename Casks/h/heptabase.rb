cask "heptabase" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "1.120.4"
  sha256 arm:          "82ccafb68b897ab618abe3e17a4b6e29193a911cb5d47265dcf29f3079fea8e2",
         intel:        "ba7d6b62295a65acd26354d6780626121d30ad86bcde70086cce0c3f76f9b5d4",
         x86_64_linux: "34efd7f5287e38205568d75df4b5aba1201aae700ea36b4183e5d4aecc728abd"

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
