cask "crossdesk" do
  arch arm: "arm64", intel: "x64"

  version "1.7.14,20261228,1"
  sha256 arm:   "eb0997c4618ad482b342955597324176a1b0530dca5130dee4dcdbfbd04f2bae",
         intel: "263a39e34c32a9ccbfa33111cff94f5449e115f5e24e881f099ce2bdd0751458"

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
