cask "tolaria" do
  arch arm: "Silicon", intel: on_system_conditional(macos: "Intel", linux: "amd64")
  os macos: "_macOS_#{arch}.dmg", linux: "_#{arch}.AppImage"

  version "2026.12.04,2026.12.4"
  sha256 arm:          "15cd53b206521f85836a95b0d3847f6401cd37cb62574fb53406caddd51b6133",
         intel:        "744b46b7d83b326bfd3d2c6e3418ba70702a06de94a8557f0c2fdd76114a7ed6",
         x86_64_linux: "fccd62efd8bffaa7fa8223d2a4f06af3d90b72c53dd61b4e769f8d77622c62cc"

  release_tag = version.csv.second || version
  on_macos do
    auto_updates true

    app "Tolaria.app"

    uninstall quit: "club.refactoring.tolaria"

    zap trash: [
      "~/.config/com.tolaria.app",
      "~/Library/Application Support/com.tolaria.app",
      "~/Library/Caches/club.refactoring.tolaria",
      "~/Library/Preferences/club.refactoring.tolaria.plist",
      "~/Library/WebKit/club.refactoring.tolaria",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Tolaria_#{release_tag}_#{arch}.AppImage", target: "Tolaria.AppImage"

    zap trash: [
      "~/.config/com.tolaria.app",
      "~/.local/share/applications/tolaria-handler.desktop",
      "~/.local/share/club.refactoring.tolaria",
      "~/.local/share/tolaria",
    ]
  end

  url "https://github.com/refactoringhq/tolaria/releases/download/v#{version.csv.first.dots_to_hyphens}/Tolaria_#{release_tag}#{os}"
  name "Tolaria"
  desc "Markdown knowledgebase manager"
  homepage "https://tolaria.md/"

  # The version formatting in the tag name can be inconsistent
  # with the version in the asset name, so we need to compare
  # both and return them in the version if they don't match.
  livecheck do
    url :url
    regex(/Tolaria[._-]v?(\d+(?:\.\d+)+)#{os}/i)
    strategy :github_latest do |json, regex|
      tag_version = json["tag_name"]&.tr("-", ".")&.gsub(/^v/, "")
      next if tag_version.blank?

      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        [tag_version, match[1]].uniq.join(",")
      end
    end
  end
end
