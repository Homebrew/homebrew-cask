cask "maestro" do
  arch arm:   "arm64",
       intel: on_system_conditional(macos: "x64", linux: "x86_64")
  name_prefix = on_system_conditional macos: "Maestro", linux: "maestro"
  url_end = on_system_conditional macos: "-mac.dmg", linux: ".AppImage"

  version "1.0.7"
  sha256 arm:          "bc8d5e90ebcafd5fa79feee5d80d5dd16b6a19dfef5627c3b05865db87b0cfb6",
         intel:        "e4cf075c7790a80a708010939abda032f73be07de2c35d66e863d51f61c34fe5",
         arm64_linux:  "427d70a1e295fb01d7276c2684355ec10fda06cc7a268d5d785c9da5b2ff8b1f",
         x86_64_linux: "bb0c0b76e99caae3f3d1a5c4cd294864c7d3e6a51ac505ff9903682be00e7ccd"

  release_version = version.csv.second || version.csv.first
  on_macos do
    depends_on macos: :monterey

    app "Maestro.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.maestro.app.sfl*",
      "~/Library/Application Support/maestro",
      "~/Library/Preferences/com.maestro.app.plist",
    ]
  end
  on_linux do
    app_image "maestro-#{release_version}-#{arch}.AppImage", target: "Maestro.AppImage"

    zap trash: "~/.config/maestro"
  end

  url "https://github.com/pedramamini/Maestro/releases/download/v#{release_version}/#{name_prefix}-#{release_version}-#{arch}#{url_end}"
  name "Maestro"
  desc "AI agent command center"
  homepage "https://runmaestro.ai/"

  livecheck do
    url :url
    regex(/v?(\d+(?:\.\d+)+(?:-RC)?)/i)
    strategy :github_latest do |json, regex|
      version = json["name"]&.[](regex, 1)
      tag_version = json["tag_name"]&.[](regex, 1)
      next if version.blank? || tag_version.blank?

      [version, tag_version].uniq.join(",")
    end
  end

  auto_updates true
end
