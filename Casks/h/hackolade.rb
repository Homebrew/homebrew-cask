cask "hackolade" do
  arch arm: "ARM64"

  version "9.1.0"
  sha256 arm:   "a6505a972a7364eb0612ee040e1a520d15b6594c3d23ce1570f805dc593d59e7",
         intel: "8c0f032e34c3eac13738ea9e76f6d1204d6a8a87c211f97a57bb751b6f1da858"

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
