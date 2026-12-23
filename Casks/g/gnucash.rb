cask "gnucash" do
  arch arm: "Arm", intel: "Intel"

  version "5.18-1"
  sha256 arm:   "a8fb1091be8a9987f9917277110e640a45aecabd1656d35bb45af2bffee774ec",
         intel: "b0696f62e51f943b3a4d0d3d05a5fb91374bf8ddc165297563896ae1df7b3ee9"

  url "https://github.com/Gnucash/gnucash/releases/download/#{version.hyphens_to_dots.major_minor}/Gnucash-#{arch}-#{version}.dmg"
  name "GnuCash"
  desc "Double-entry accounting program"
  homepage "https://code.gnucash.org/website/"

  livecheck do
    url :url
    regex(/^Gnucash-#{arch}[._-]v?(\d+(?:[.-]\d+)+)\.dmg$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on :macos

  app "Gnucash.app"

  zap trash: [
    "~/Library/Application Support/Gnucash",
    "~/Library/Preferences/org.gnucash.Gnucash.plist",
    "~/Library/Saved Application State/org.gnucash.Gnucash.savedState",
  ]
end
