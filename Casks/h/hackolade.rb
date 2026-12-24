cask "hackolade" do
  arch arm: "ARM64"

  version "9.1.1"
  sha256 arm:   "9c8f47e61ebc8541136de39477a751a992bf40d03d9c17de384973b0be9775e0",
         intel: "3cb475cfdb6dfa6e0284696fd8a423b45590dc42d7fd260be12e58c09117ee81"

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
