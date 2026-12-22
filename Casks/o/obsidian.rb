cask "obsidian" do
  arch arm: on_system_conditional(linux: "-arm64")
  os macos: "dmg", linux: "AppImage"

  version "1.16.2"
  sha256 arm:          "fbe15c03e21526a54c8a770de4abbb3fa8b9771bdb8db5a6084c6b0ec50ec81c",
         intel:        "fbe15c03e21526a54c8a770de4abbb3fa8b9771bdb8db5a6084c6b0ec50ec81c",
         arm64_linux:  "c51b0cc379c66987be663c8fd0e6bb6a7555cabe9051f290dc7a6b2e2cf5975d",
         x86_64_linux: "f864abc0c82497b1487ba764f1b5332beb1673cd37ceb76c948f4d71fc73b8b5"

  on_macos do
    depends_on macos: :ventura

    app "Obsidian.app"
    binary "#{appdir}/Obsidian.app/Contents/MacOS/obsidian-cli", target: "obsidian"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/md.obsidian.sfl*",
      "~/Library/Application Support/obsidian",
      "~/Library/Preferences/md.obsidian.plist",
      "~/Library/Saved Application State/md.obsidian.savedState",
    ]
  end
  on_linux do
    app_image "Obsidian-#{version}#{arch}.AppImage", target: "Obsidian.AppImage"

    zap trash: "~/.config/obsidian"
  end

  url "https://github.com/obsidianmd/obsidian-releases/releases/download/v#{version}/Obsidian-#{version}#{arch}.#{os}"
  name "Obsidian"
  desc "Knowledge base that works on top of a local folder of plain text Markdown files"
  homepage "https://obsidian.md/"

  livecheck do
    url "https://raw.githubusercontent.com/obsidianmd/obsidian-releases/master/desktop-releases.json"
    strategy :json do |json|
      json["latestVersion"]
    end
  end

  auto_updates true
end
