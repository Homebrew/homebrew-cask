cask "hackolade" do
  arch arm: "ARM64"

  version "9.1.2"
  sha256 arm:   "f794eb85b7c134ee09b8977d5bc4e2569f318d1a39056ea4db14cf864c282940",
         intel: "7f944cc2238beab4fa5fcf9c532cb23d0c150f94d0d3d9405a17b53344ddfb21"

  url "https://hackolade.s3.amazonaws.com/previous/v#{version}/Hackolade-mac#{arch}-setup-signed.pkg"
  name "Hackolade"
  desc "Polyglot data modelling software"
  homepage "https://hackolade.com/"

  livecheck do
    url "https://hackolade.com/versionInfo/versioninfo.json"
    strategy :json do |json|
      json["versions"]&.values&.filter_map do |items|
        version = items.find { |item| item["os"] == "macintosh" }&.dig("version")
        next if version.blank?

        "#{version["major"]}.#{version["minor"]}.#{version["revisionNumber"]}"
      end
    end
  end

  depends_on macos: :ventura

  pkg "Hackolade-mac#{arch}-setup-signed.pkg"

  uninstall pkgutil: "com.hackolade.pkg.Hackolade"

  zap trash: [
    "~/Library/Application Support/Hackolade",
    "~/Library/Preferences/com.electron.hackolade.plist",
    "~/Library/Saved Application State/com.electron.hackolade.savedState",
  ]
end
