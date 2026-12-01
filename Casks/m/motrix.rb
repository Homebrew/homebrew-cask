cask "motrix" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.5.1"
  sha256 arm:          "822c3250f7955996db76e80fa653ee9404953056a183e50e3293bf36c19c18f2",
         intel:        "c4acdacdc12f0d8eff5fb446ee61aec2546b568f3562326c30efe372c119b8ed",
         arm64_linux:  "ae300d29d9bb908c49bc10e2580aa4abbaf4742352b48fe8b78ad4df1fcfe791",
         x86_64_linux: "dd12fde946698f3db208fb4eb888bfca81307a2cf7648cba4e9aad5aace9e29c"

  on_macos do
    depends_on macos: :ventura

    app "Motrix.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.motrix.native.sfl*",
      "~/Library/Application Support/Motrix",
      "~/Library/Caches/app.motrix.native",
      "~/Library/Logs/Motrix",
      "~/Library/Preferences/app.motrix.native.plist",
      "~/Library/Saved Application State/app.motrix.native.savedState",
    ]
  end
  on_linux do
    app_image "Motrix-#{version}-#{arch}.AppImage", target: "Motrix.AppImage"

    zap trash: "~/.config/Motrix"
  end

  url "https://github.com/agalwood/Motrix/releases/download/v#{version}/Motrix-#{version}-#{arch}.#{os}"
  name "Motrix"
  desc "Open-source download manager"
  homepage "https://motrix.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "motrix@beta"
end
