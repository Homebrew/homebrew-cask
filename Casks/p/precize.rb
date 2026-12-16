cask "precize" do
  version "2.0,2026.12"
  sha256 "789ef4b57877a927858bcc2b09356127d8b6572d3f07a3c2225a906d9acf3504"

  url "https://eclecticlight.co/wp-content/uploads/#{version.csv.second.major}/#{version.csv.second.minor}/precize#{version.major}.zip"
  name "Precize"
  desc "Detailed information for files, bundles and folders"
  homepage "https://eclecticlight.co/taccy-signet-precize-alifix-utiutility-alisma/"

  livecheck do
    url "https://raw.githubusercontent.com/hoakleyelc/updates/master/eclecticapps.plist"
    regex(%r{/(\d+)/(\d+)/[^/]+?$}i)
    strategy :xml do |xml, regex|
      item = xml.elements["//dict[key[text()='AppName']/following-sibling::*[1][text()='Precize']]"]
      next unless item

      version = item.elements["key[text()='Version']"]&.next_element&.text
      url = item.elements["key[text()='URL']"]&.next_element&.text
      match = url.strip.match(regex) if url
      next if version.blank? || match.blank?

      "#{version.strip},#{match[1]}.#{match[2]}"
    end
  end

  depends_on macos: :sonoma

  app "precize#{version.major}/Precize.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.eclecticlight.precize.sfl*",
    "~/Library/Caches/co.eclecticlight.Precize",
    "~/Library/HTTPStorages/co.eclecticlight.Precize",
    "~/Library/Preferences/co.eclecticlight.Precize.plist",
    "~/Library/Saved Application State/co.eclecticlight.Precize.savedState",
  ]
end
