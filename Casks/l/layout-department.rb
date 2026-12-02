cask "layout-department" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "de94a6ee9c395f44ce50a3606fcef583ae3a105fac7c89e41b2d9c5630427f45",
         intel: "1b83e7712c86342dee7802c6fd237482e3291aa2610ed02c2f01f4eee56cf262"

  url "https://downloads.layoutdepartment.com/Layout%20Department-Mac-#{version}-#{arch}.zip"
  name "Layout Department"
  desc "Imposition software for laying out books, zines and booklets from PDFs"
  homepage "https://layoutdepartment.com/"

  livecheck do
    url "https://downloads.layoutdepartment.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Layout Department.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.anemone.layout-department.sfl*",
    "~/Library/Application Support/Layout Department",
    "~/Library/Logs/Layout Department",
    "~/Library/Preferences/com.anemone.layout-department.plist",
  ]
end
