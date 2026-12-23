cask "devonthink" do
  on_monterey :or_older do
    version "3.9.16"
    sha256 "b7c6990ce7cad9e69071a8c7e0c2f9d6c18348cc11b839049163d73adcc3add7"

    url "https://download.devontechnologies.com/download/devonthink/#{version}/DEVONthink_#{version.major}.app.zip"

    livecheck do
      skip "Legacy version"
    end

    app "DEVONthink #{version.major}.app"
  end
  on_ventura :or_newer do
    version "4.5"
    sha256 "b7c6990ce7cad9e69071a8c7e0c2f9d6c18348cc11b839049163d73adcc3add7"

    url "https://download.devontechnologies.com/download/devonthink/#{version}/DEVONthink.app.zip"

    # The appcast may include unstable versions where upstream doesn't specify a
    # separate channel, so we have to identify stable versions using a regex.
    livecheck do
      url "https://api.devontechnologies.com/1/apps/sparkle/sparkle.php?id=300900000"
      regex(/^v?(\d+(?:\.\d+)+)$/i)
      strategy :sparkle do |items, regex|
        items.map { |item| item.version[regex, 1] }
      end
    end

    app "DEVONthink.app"
  end

  name "DEVONthink"
  desc "Collect, organise, edit and annotate documents"
  homepage "https://www.devontechnologies.com/apps/devonthink"

  auto_updates true
  depends_on :macos

  zap trash: [
    "~/Library/Application Scripts/com.devon-technologies.*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.devon-technologies.think*.sfl*",
    "~/Library/Application Support/DEVONthink*",
    "~/Library/Caches/com.apple.helpd/Generated/com.devontechnologies.devonthink.help*",
    "~/Library/Caches/com.devon-technologies.think*",
    "~/Library/Containers/com.devon-technologies.*",
    "~/Library/Cookies/com.devon-technologies.think*.binarycookies",
    "~/Library/Group Containers/679S2QUWR8.think*",
    "~/Library/HTTPStorages/com.devon-technologies.think",
    "~/Library/Metadata/com.devon-technologies.think*",
    "~/Library/Preferences/com.devon-technologies.think*",
    "~/Library/Saved Application State/com.devon-technologies.think*.savedState",
    "~/Library/Scripts/Applications/DEVONagent",
    "~/Library/Scripts/Folder Action Scripts/DEVONthink*",
    "~/Library/WebKit/com.devon-technologies.think*",
  ]
end
