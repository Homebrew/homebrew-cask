cask "second-life-viewer" do
  version "26.5.1.44796176794"
  sha256 "0afff49381ec32ad66fbb1be3cd5dbe1839f3546a5bdbe4b813f2568303d393f"

  url "https://viewer-download.secondlife.com/Viewer_#{version.major}/Second_Life_#{version.dots_to_underscores}_universal.dmg"
  name "Linden Lab Second Life Viewer"
  desc "3D browsing software for Second Life online virtual world"
  homepage "https://secondlife.com/"

  livecheck do
    url "https://secondlife.com/downloads"
    regex(/Second[._-]Life[._-]v?(\d+(?:[._]\d+)+)(?:[._-](?:universal|x86_64))?\.dmg/i)
    strategy :page_match do |page, regex|
      match = page.match(regex)
      next if match.blank?

      match[1].tr("_", ".")
    end
  end

  depends_on :macos

  app "Second Life Viewer.app"

  zap trash: [
    "~/Library/Application Support/SecondLife",
    "~/Library/Caches/com.secondlife.indra.viewer",
    "~/Library/Caches/SecondLife",
    "~/Library/Preferences/com.secondlife.indra.viewer.plist",
  ]
end
