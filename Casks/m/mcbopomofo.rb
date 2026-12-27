cask "mcbopomofo" do
  version "3.1.1,2510"
  sha256 "7e6ae8b717d2c36cbd11a4ad0d23cb8dbaeb6b9e6c48b2de1c4f83655203827a"

  url "https://github.com/openvanilla/McBopomofo/releases/download/#{version.csv.first}/McBopomofo-Installer-#{version.csv.first}.zip"
  name "McBopomofo"
  desc "Input method for Bopomofo (Phonetic Symbols of Mandarin Chinese)"
  homepage "https://mcbopomofo.openvanilla.org/"

  livecheck do
    url "https://raw.githubusercontent.com/openvanilla/McBopomofo/master/Source/McBopomofo-Info.plist"
    strategy :xml do |xml|
      short_version = xml.elements["//key[text()='CFBundleShortVersionString']"]&.next_element&.text
      version = xml.elements["//key[text()='CFBundleVersion']"]&.next_element&.text
      next if short_version.blank? || version.blank?

      "#{short_version.strip},#{version.strip}"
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
