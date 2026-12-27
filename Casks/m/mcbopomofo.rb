cask "mcbopomofo" do
  version "3.1.1,2510"
  sha256 "7e6ae8b717d2c36cbd11a4ad0d23cb8dbaeb6b9e6c48b2de1c4f83655203827a"

  url "https://github.com/openvanilla/McBopomofo/releases/download/#{version.csv.first}/McBopomofo-Installer-#{version.csv.first}.zip"
  name "McBopomofo"
  desc "Input method for Bopomofo (Phonetic Symbols of Mandarin Chinese)"
  homepage "https://mcbopomofo.openvanilla.org/"

  # The plist on `master` changes before a release is published and can hold a
  # `-dev` version afterwards, so we read the build number at the release tag.
  livecheck do
    url :url
    strategy :github_latest do |json|
      tag = json["tag_name"]
      next if tag.blank?

      plist = Homebrew::Livecheck::Strategy.page_content("https://raw.githubusercontent.com/openvanilla/McBopomofo/#{tag}/Source/McBopomofo-Info.plist")
      build = plist[:content]&.[](%r{<key>CFBundleVersion</key>\s*<string>(\d+)</string>}i, 1)
      next if build.blank?

      "#{tag},#{build}"
    end
  end

  depends_on :macos
  container nested: "McBopomofoInstaller.app/Contents/Resources/NotarizedArchives/McBopomofo-r#{version.csv.second}.zip"

  input_method "McBopomofo.app"

  uninstall quit: "org.openvanilla.inputmethod.McBopomofo"

  zap trash: [
    "~/Library/Caches/org.openvanilla.inputmethod.McBopomofo",
    "~/Library/HTTPStorages/org.openvanilla.inputmethod.McBopomofo",
    "~/Library/Preferences/org.openvanilla.inputmethod.McBopomofo.plist",
    "~/Library/Saved Application State/org.openvanilla.McBopomofo.McBopomofoInstaller.savedState",
  ]

  caveats do
    logout
  end
end
