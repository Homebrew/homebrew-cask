cask "bambu-studio@beta" do
  asset_prefix = on_system_conditional macos: "Bambu_Studio_v", linux: "BambuStudio_ubuntu24.04-v"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"
  livecheck_regex = on_system_conditional(
    macos: %r{
      /\D*(\d+(?:\.\d+)+[^/]*?)/
      Bambu[._-]?Studio(?:[._-]mac)?[._-]
      v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg
    }ix,
    linux: %r{
      /\D*(\d+(?:\.\d+)+[^/]*?)/
      Bambu[._-]?Studio[._-]ubu(?:ntu)?[._-]?2[468](?:\.\d+)*[._-]
      v?(\d+(?:\.\d+)+)[._-](\d+)\.AppImage
    }ix,
  )

  on_macos do
    version "02.09.02.65,20261207204539"
    sha256 "9e7b79a3f78fa1513fc9521db5f8d38b8d96140660b318cdfe978df53e02f1c8"

    app "BambuStudio.app"

    zap trash: [
      "/Library/Logs/DiagnosticsReports/BambuStudio*",
      "~/Library/Application Support/BambuStudio",
      "~/Library/Application Support/BambuStudioBeta",
      "~/Library/Caches/com.bambulab.bambu-studio",
      "~/Library/HTTPStorages/com.bambulab.bambu-studio.binarycookies",
      "~/Library/Preferences/com.bambulab.bambu-studio.plist",
      "~/Library/Saved Application State/com.bambulab.bambu-studio.savedState",
      "~/Library/WebKit/com.bambulab.bambu-studio",
    ]
  end
  on_linux do
    version "02.09.02.65,20261208142859"
    sha256 "7a94fed5e851157dd6ec18877a7657dd6d6407284c592736d3144555ed5bc04c"

    depends_on arch: :x86_64

    app_image "#{asset_prefix}#{version.csv.first}-#{version.csv.second}.#{url_end}",
              target: "BambuStudio.AppImage"

    zap trash: "~/.config/BambuStudio"
  end

  release_version = version.csv.third || version.csv.first
  url "https://github.com/bambulab/BambuStudio/releases/download/v#{release_version}/#{asset_prefix}#{version.csv.first}-#{version.csv.second}.#{url_end}"
  name "Bambu Studio Beta"
  desc "3D model slicing software for 3D printers, maintained by Bambu Lab"
  homepage "https://bambulab.com/en/download/studio"

  livecheck do
    url :url
    regex(livecheck_regex)
    strategy :github_releases do |json, regex|
      json.flat_map do |release|
        next if release["draft"]

        release["assets"]&.map do |asset|
          match = asset["browser_download_url"]&.match(regex)
          next if match.blank?

          parts = match.values_at(2, 3)
          parts << match[1] if match[1] != match[2]
          parts.join(",")
        end
      end.compact
    end
  end

  conflicts_with cask: "bambu-studio"
end
