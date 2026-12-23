cask "photostickies" do
  version "7.0"
  sha256 "0974611dd58c7f4d944a247bec81aab3ca7165ec8c2081f361b0f65ab256a253"

  url "https://download.devontechnologies.com/download/freeware/photostickies/#{version}/PhotoStickies.app.zip"
  name "PhotoStickies"
  desc "Show photos or camera feeds on the desktop"
  homepage "https://www.devontechnologies.com/apps/freeware"

  livecheck do
    url "https://api.devontechnologies.com/1/apps/updates.plist.php?product=PhotoStickies&version=#{version}"
    strategy :xml do |xml|
      version = xml.elements["//key[text()='PhotoStickies']"]&.next_element&.text
      next if version.blank?

      version.strip
    end
  end

  depends_on macos: :sequoia

  app "PhotoStickies.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.grunenberg.PhotoStickies.sfl*",
    "~/Library/Application Support/PhotoStickies",
    "~/Library/Caches/org.grunenberg.PhotoStickies",
    "~/Library/Caches/PhotoStickies",
    "~/Library/HTTPStorages/org.grunenberg.PhotoStickies",
    "~/Library/Preferences/org.grunenberg.PhotoStickies.plist",
    "~/Library/Saved Application State/org.grunenberg.PhotoStickies.savedState",
  ]
end
