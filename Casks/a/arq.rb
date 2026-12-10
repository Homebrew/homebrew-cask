cask "arq" do
  version "7.53.2"
  sha256 "f29c0d284a05093f8e910b495ebe5e7e40e7b3daef49ac11bfecff1283a1534a"

  url "https://www.arqbackup.com/download/arqbackup/Arq#{version}.pkg"
  name "Arq"
  desc "Multi-cloud backup application"
  homepage "https://www.arqbackup.com/"

  livecheck do
    url "https://www.arqbackup.com/download/arqbackup/arq#{version.major}_release_notes.html"
    regex(/Version\s+v?(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on :macos

  pkg "Arq#{version}.pkg"
  binary "#{appdir}/Arq.app/Contents/Resources/arqc"

  uninstall launchctl: [
              "com.haystacksoftware.arqagent",
              "com.haystacksoftware.ArqMonitor",
            ],
            quit:      "com.haystacksoftware.Arq",
            pkgutil:   "com.haystacksoftware.Arq",
            delete:    "/Applications/Arq.app"

  zap delete: "/Library/Logs/ArqAgent",
      trash:  [
        "/Library/Application Support/ArqAgent",
        "/Library/Application Support/ArqAgentAPFS",
        "~/Library/Application Support/Arq *",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.haystacksoftware.arqmonitor.sfl*",
        "~/Library/Arq *",
        "~/Library/Arq",
        "~/Library/HTTPStorages/com.haystacksoftware.Arq*",
        "~/Library/Logs/Arq*",
        "~/Library/Preferences/com.haystacksoftware.Arq.plist",
        "~/Library/Preferences/com.haystacksoftware.ArqMonitor.plist",
      ]
end
