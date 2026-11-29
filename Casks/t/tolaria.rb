cask "tolaria" do
  arch arm: "Silicon", intel: on_system_conditional(macos: "Intel", linux: "amd64")
  os macos: "_macOS_#{arch}.dmg", linux: "_#{arch}.AppImage"

  version "2026.11.29"
  sha256 arm:          "4913e62aff1e8821e72d9b20919c6d8327d301fe326c5f8554f9737badef8ecd",
         intel:        "cb6048fdf1b35f3d6873ae5e4825f1a8866a642b9b5aa8c21415b264a42d562f",
         x86_64_linux: "0d3356687aded1ae3f8a44cbf3ecb983ce19f1a3ca01bb0d655f1ae63e5455f6"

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
