cask "snapcapture" do
  version "1.2.241,413"
  sha256 "723716c6fcdd04b662afa77a2b4a0f74cf1cbe2c14a36c699b2d64602968fcbe"

  url "https://rovellum.com/download/Rovellum-SnapCapture-#{version.csv.first}-#{version.csv.second}.dmg"
  name "SnapCapture"
  desc "Screen capture utility"
  homepage "https://rovellum.com/"

  livecheck do
    url "https://rovellum.com/updates/macos.json"
    regex(/(\d+(?:\.\d+)+)\s*\(build\s*(\d+)\)/i)
    strategy :json do |json, regex|
      match = json["version"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :sonoma

  app "SnapCapture.app"

  uninstall quit: "com.rovellum.snapcapture"

  zap trash: [
    "~/Library/Application Support/com.rovellum.snapcapture",
    "~/Library/Application Support/SnapCapture",
    "~/Library/Preferences/com.rovellum.snapcapture.plist",
  ]
end
