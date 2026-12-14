cask "ibabel" do
  version "6.0,2026,12"
  sha256 "1c55e9156c843467abba187cfa436a27f88d580636a1968e1545b77553c62bb8"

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
    "~/Library/Caches/com.macinchem.iBabel",
    "~/Library/WebKit/com.macinchem.iBabel",
  ]
end
