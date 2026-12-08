cask "anomaly-spaceman" do
  version "0.3.11,ebeb0b8784d8b7da476fcacafd09ba4a75cb0d5dbf8c56152ce844b3d0c0c52f"
  sha256 "ebeb0b8784d8b7da476fcacafd09ba4a75cb0d5dbf8c56152ce844b3d0c0c52f"

  url "https://anoma.ly/release/spaceman/files/#{version.csv.second}/Spaceman.zip"
  name "Spaceman"
  desc "Tiling window manager"
  homepage "https://anoma.ly/spaceman/"

  livecheck do
    url "https://anoma.ly/release/spaceman/desktop/stable.json"
    strategy :json do |json|
      version = json.dig("release", "version")
      sha256 = json.dig("release", "targets", "macos-arm64", "sha256")
      next if version.blank? || sha256.blank?

      "#{version},#{sha256}"
    end
  end

  auto_updates true
  conflicts_with cask: "spaceman"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Spaceman.app"
  binary "#{appdir}/Spaceman.app/Contents/MacOS/spaceman"

  uninstall quit: "anomaly.spaceman"

  zap trash: [
    "~/Library/Application Support/Spaceman",
    "~/Library/Preferences/anomaly.spaceman.plist",
  ]
end
