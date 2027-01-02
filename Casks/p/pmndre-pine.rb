cask "pmndre-pine" do
  arch arm: "arm64", intel: "x64"

  version "0.114.1"
  sha256 arm:   "6af6d1abb801f666d95268b93b4c805c78ff593b5de97ba9f2ef3b14f9b7a252",
         intel: "6d2aa319c3479882ac36ffe53eb3482ebf13772c5e0ec3566bff52260778100f"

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
