cask "pmndre-pine" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "0.100.0"
    sha256 "05a1b3162d0de634bc82794921a8920f1e1454417965e3be1621a45b39e84e81"
  end
  on_intel do
    version "0.101.0"
    sha256 "80bdaafce2fdc5a18830c3dcff575f22c64c6fe849615fff5b32fb0774cb73f8"
  end

  url "https://github.com/pmndre/pine/releases/download/v#{version}/Pine-#{version}-#{arch}.dmg"
  name "Pine"
  desc "Event-driven multi-agent daemon and its desktop app"
  homepage "https://pine.pmnd.re/"

  # Upstream sometimes publishes a release without a disk image for both
  # architectures, so we check the release assets for each one separately.
  livecheck do
    url :url
    regex(/^Pine[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map { |asset| asset["name"]&.[](regex, 1) }
      end.flatten
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pine.app"
  binary "#{appdir}/Pine.app/Contents/Resources/bin/pine"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.pine.desktop.sfl*",
        "~/Library/Application Support/Pine",
        "~/Library/Caches/dev.pine.desktop",
        "~/Library/Caches/dev.pine.desktop.ShipIt",
        "~/Library/HTTPStorages/dev.pine.desktop",
        "~/Library/Preferences/dev.pine.desktop.plist",
        "~/Library/Saved Application State/dev.pine.desktop.savedState",
      ],
      rmdir: "~/.pine"
end
