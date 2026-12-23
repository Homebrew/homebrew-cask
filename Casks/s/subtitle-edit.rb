cask "subtitle-edit" do
  arch arm: "ARM64", intel: "x64"
  os macos: "macOS", linux: "Linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "5.5.0"
  sha256 arm:          "68c354334181602b7ce191345de2e758978e005465b0d69ebf5a8fb17aafe912",
         intel:        "8663e5b4ae5a8d28b125bc30de7dfc654bacc521e3be743d6ea423e9d19fa8dd",
         arm64_linux:  "d2ef4cd874454657cc184f278dfd13c721e70bbe48a772aba8694aad58e8d6dd",
         x86_64_linux: "4e744c3c057f22bce13f2621406acdb3fa28fa414c653b1238c6a11279f9b937"

  on_macos do
    depends_on macos: :monterey

    app "Subtitle Edit.app"

    zap trash: [
      "/Library/Logs/DiagnosticReports/SubtitleEdit_*.diag",
      "~/Library/Application Support/Subtitle Edit",
      "~/Library/Preferences/dk.nikse.subtitleedit.plist",
    ]
  end
  on_linux do
    binary "SubtitleEdit", target: "subtitleedit"

    zap trash: "~/.config/Subtitle Edit"
  end

  url "https://github.com/SubtitleEdit/subtitleedit/releases/download/v#{version}/SubtitleEdit-#{os}-#{arch}.#{url_end}"
  name "Subtitle Edit"
  desc "Subtitle editor"
  homepage "https://www.nikse.dk/subtitleedit"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
