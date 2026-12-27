cask "crossdesk" do
  arch arm: "arm64", intel: "x64"

  version "1.7.14,20261228"
  sha256 arm:   "bae6f216ccbf2733c1636b354812f10f763e4d2e04a6ed3e1bfe953b8f97f2fe",
         intel: "6ee6173aa63285140ae834463cbd51be92517709a3fa6e5245bfa34786bc5d5b"

  build_suffix = "-#{version.csv.third}" if version.csv.third

  url "https://github.com/kunkundi/crossdesk/releases/download/v#{version.csv.first}#{build_suffix}-#{version.csv.second}/crossdesk-macos-#{arch}-v#{version.csv.first}#{build_suffix}-#{version.csv.second}.pkg"
  name "CrossDesk"
  desc "Remote desktop software"
  homepage "https://www.crossdesk.cn/"

  # Upstream tags are `<version>-<date>`, then `<version>-<build>-<date>` for
  # follow-up builds, which sort as older, so we put the date before the build.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)(?:-(\d+))?-(\d{8})$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      match.values_at(1, 3, 2).compact.join(",")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  pkg "crossdesk-macos-#{arch}-v#{version.csv.first}#{build_suffix}-#{version.csv.second}.pkg"

  uninstall launchctl: "CrossDesk",
            quit:      "cn.crossdesk.app",
            pkgutil:   [
              "cn.crossdesk.app",
              "cn.crossdesk.microphone.driver",
            ]

  zap delete: "/Library/Application Support/CrossDesk",
      trash:  [
        "~/.cache/CrossDesk",
        "~/.config/CrossDesk",
        "~/Library/Logs/CrossDesk",
        "~/Library/Preferences/cn.crossdesk.app.plist",
      ]
end
