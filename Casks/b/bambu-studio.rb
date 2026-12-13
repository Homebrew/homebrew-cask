cask "bambu-studio" do
  os macos: "mac", linux: "ubuntu24.04"
  name_start = on_system_conditional macos: "Bambu_Studio", linux: "BambuStudio"
  asset_prefix = on_system_conditional macos: "Bambu_Studio_v", linux: "#{name_start}_#{os}-v"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"
  asset_timestamp = on_system_conditional macos: "20261207204539", linux: "20261208142859"

  version "02.09.02.65,20261207204539"
  sha256 arm:          "9e7b79a3f78fa1513fc9521db5f8d38b8d96140660b318cdfe978df53e02f1c8",
         intel:        "9e7b79a3f78fa1513fc9521db5f8d38b8d96140660b318cdfe978df53e02f1c8",
         x86_64_linux: "7a94fed5e851157dd6ec18877a7657dd6d6407284c592736d3144555ed5bc04c"

  on_macos do
    app "BambuStudio.app"

    zap trash: [
      "/Library/Logs/DiagnosticsReports/BambuStudio*",
      "~/Library/Application Support/BambuStudio",
      "~/Library/Caches/com.bambulab.bambu-studio",
      "~/Library/HTTPStorages/com.bambulab.bambu-studio.binarycookies",
      "~/Library/Preferences/com.bambulab.bambu-studio.plist",
      "~/Library/Saved Application State/com.bambulab.bambu-studio.savedState",
      "~/Library/WebKit/com.bambulab.bambu-studio",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "#{name_start}_#{os}-v#{version.csv.first}-#{asset_timestamp}.#{url_end}",
              target: "BambuStudio.AppImage"

    zap trash: "~/.config/BambuStudio"
  end

  release_version = version.csv.third || version.csv.first
  url "https://github.com/bambulab/BambuStudio/releases/download/v#{release_version}/#{asset_prefix}#{version.csv.first}-#{asset_timestamp}.#{url_end}"
  name "Bambu Studio"
  desc "3D model slicing software for 3D printers, maintained by Bambu Lab"
  homepage "https://bambulab.com/en/download/studio"

  livecheck do
    url :url
    regex(%r{/\D*(\d+(?:\.\d+)+[^/]*?)/Bambu[._-]Studio(?:[._-]mac)?[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        parts = match.values_at(2, 3)
        parts << match[1] if match[1] != match[2]
        parts.join(",")
      end
    end
  end

  conflicts_with cask: "bambu-studio@beta"
end
