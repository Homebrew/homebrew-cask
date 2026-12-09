cask "sonic-visualiser" do
  version "5.2.2"
  sha256 "e505b1044444a3b763424e31a9b205ce9dbf26f535a6a1bca73008be34afd34d"

  release_version = version.csv.second || version.csv.first
  url "https://github.com/sonic-visualiser/sonic-visualiser/releases/download/sv_v#{release_version}/Sonic.Visualiser.#{version.csv.first}.dmg"
  name "Sonic Visualiser"
  desc "Visualisation, analysis, and annotation of music audio recordings"
  homepage "https://www.sonicvisualiser.org/"

  livecheck do
    url :url
    regex(%r{/\D*(\d+(?:\.\d+)+)/Sonic[._-]?Visualiser[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        match.values_at(2, 1).uniq.join(",")
      end
    end
  end

  depends_on :macos

  app "Sonic Visualiser.app"

  uninstall quit:   "org.sonicvisualiser.SonicVisualiser",
            signal: ["TERM", "org.sonicvisualiser.SonicVisualiser"]

  zap trash: [
    "~/Library/Application Support/sonic-visualiser",
    "~/Library/Preferences/org.sonicvisualiser.Sonic Visualiser.plist",
    "~/Library/Preferences/org.sonicvisualiser.SonicVisualiser.plist",
    "~/Library/Saved Application State/org.sonicvisualiser.SonicVisualiser.savedState",
  ]
end
