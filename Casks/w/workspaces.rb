cask "workspaces" do
  version "2.3.1"
  sha256 "f479d12775836d749e1fc5a38e019bff8019362940a0d322c346383e3fc519ed"

  url "https://www.apptorium.com/public/products/workspaces/releases/Workspaces-#{version}.zip"
  name "Workspaces"
  desc "Workspace organising app"
  homepage "https://www.apptorium.com/workspaces"

  livecheck do
    url "https://www.apptorium.com/updates/workspaces"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Workspaces.app"

  uninstall quit: "com.apptorium.Workspaces#{version.major}-paddle"

  zap trash: [
    "~/Library/Application Scripts/com.apptorium.Workspaces*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.apptorium.workspaces*.sfl*",
    "~/Library/Application Support/com.apptorium.Workspaces*",
    "~/Library/Application Support/Workspaces",
    "~/Library/Caches/com.apptorium.Workspaces*",
    "~/Library/Containers/com.apptorium.Workspaces*",
    "~/Library/Cookies/com.apptorium.Workspaces*.binarycookies",
    "~/Library/HTTPStorages/com.apptorium.Workspaces*",
    "~/Library/Preferences/com.apptorium.Workspaces*.plist",
  ]
end
