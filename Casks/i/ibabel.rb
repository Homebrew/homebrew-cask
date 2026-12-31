cask "ibabel" do
  version "6.2.2,2026,12"
  sha256 "bdb27914181b014a71bd57063965f2d40f844be3cff540a9921e3c3e64ff17c4"

  url "https://macinchem.org/wp-content/uploads/#{version.csv.second}/#{version.csv.third}/iBabel-#{version.csv.first}.zip"
  name "iBabel"
  desc "GUI for the cheminformatics toolkit OpenBabel"
  homepage "https://macinchem.org/ibabel/"

  livecheck do
    url "https://macinchem.org/?sdm_process_download=1&download_id=3339"
    regex(%r{/uploads/(\d+)/(\d+)/iBabel[._-]v?(\d+(?:\.\d+)+)\.zip}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      "#{match[3]},#{match[1]},#{match[2]}"
    end
  end

  depends_on formula: "open-babel"
  depends_on macos: :ventura

  app "iBabel.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.macinchem.ibabel.sfl*",
    "~/Library/Caches/com.macinchem.iBabel",
    "~/Library/Preferences/com.macinchem.iBabel.plist",
    "~/Library/WebKit/com.macinchem.iBabel",
  ]
end
