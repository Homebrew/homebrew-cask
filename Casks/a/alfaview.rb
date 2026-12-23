cask "alfaview" do
  version "9.31.3"
  sha256 "5288b2d6f08cd76ad4468a0f0e58f5121fdcef41f6ce5ed114f5066911a0ae3c"

  url "https://assets.alfaview.com/stable/mac/alfaview-mac-production-#{version}.pkg"
  name "Alfaview"
  desc "Audio video conferencing"
  homepage "https://alfaview.com/"

  livecheck do
    url "https://production-alfaview-assets.alfaview.com/stable/mac/version.info"
    strategy :json do |json|
      json["versions"]&.first&.[]("version")
    end
  end

  depends_on macos: :monterey

  pkg "alfaview-mac-production-#{version}.pkg"

  uninstall quit:    "com.alfaview.desktop",
            pkgutil: "com.alfaview.desktop"

  zap trash: [
    "~/Library/Application Support/alfaview",
    "~/Library/Caches/alfaview Video Conferencing Systems GmbH & Co. KG",
  ]
end
