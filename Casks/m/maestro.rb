cask "maestro" do
  arch arm:   "arm64",
       intel: on_system_conditional(macos: "x64", linux: "x86_64")
  name_prefix = on_system_conditional macos: "Maestro", linux: "maestro"
  url_end = on_system_conditional macos: "-mac.dmg", linux: ".AppImage"

  version "1.0.5"
  sha256 arm:          "140ffbca2dd8c6f719dcffe882838a9a80faf25b0a545a6a1839912251034f0d",
         intel:        "4de683012b659558e83a93efd2335db7f8fee21d5a3495e2dc94d163fa4728df",
         arm64_linux:  "40deefaf9fb0dbdfa0cd1669e0b810d1118681c6715b3b6fe0a3217d06a36027",
         x86_64_linux: "8626a7ca5a1599e7a74894e486738f569bfb2b89be8cf011af413ae4635e19d7"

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
