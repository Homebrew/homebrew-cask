cask "studiolinkstandalone" do
  version "26.11.0"
  sha256 "a7a1d08b908587b837b1dc877c3ce47a0ddb02747fb92fc2da89bf1f597665bf"

  url "https://download.studio.link/releases/v#{version}-stable/studio-link-standalone-v#{version}-stable-macos_universal.zip"
  name "Studio Link Standalone"
  desc "SIP application to create high quality Audio over IP (AoIP) connections"
  homepage "https://studio-link.de/"

  livecheck do
    url "https://doku.studio-link.de/standalone/installation-standalone.html"
    regex(%r{href=.*?/releases/v?(\d+(?:\.\d+)+)-stable/studio}i)
  end

  depends_on :macos

  app "StudioLink.app"

  zap trash: "~/Library/Saved Application State/link.studio.standalone.savedState"
end
