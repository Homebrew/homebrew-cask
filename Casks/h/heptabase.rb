cask "heptabase" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "1.120.1"
  sha256 arm:          "574010c32b419f6f7b53fe14d57736c30a39b06f2fa2d81d48a1c65ed119c209",
         intel:        "2e32b3516ce24990d75bc8a6012c8dae1f2c871f6866995c3e66843bfd86ad8a",
         x86_64_linux: "82dfe91fd6609752a761f9dce135708c298d1589ab32c6ee6402419dad9155e5"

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
