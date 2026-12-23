cask "maestro" do
  arch arm:   "arm64",
       intel: on_system_conditional(macos: "x64", linux: "x86_64")
  name_prefix = on_system_conditional macos: "Maestro", linux: "maestro"
  url_end = on_system_conditional macos: "-mac.dmg", linux: ".AppImage"

  version "1.0.6"
  sha256 arm:          "dab686a6798e1307de3bbfbb709a05dfe4ce4c704c0618c2adf7300c25de32c4",
         intel:        "f9f2044a782f7723376b9c3f81f274f85f2d784bfe5fb3b617bccb7efb283e33",
         arm64_linux:  "6615bdb1c7835e0e672b0ffd96cfb377f812aeb0a8dc57273314f691606cbd98",
         x86_64_linux: "6abad28e3da941e8107bc2baf5f7e0b6204916e3af3240879aed1741cff37174"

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
