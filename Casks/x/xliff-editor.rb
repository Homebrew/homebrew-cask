cask "xliff-editor" do
  version "4.2"
  sha256 :no_check

  url "https://sweetpproductions.com/products/xliffeditor/XliffEditor.dmg"
  name "Xliff Editor"
  desc "Localization file editor"
  homepage "https://xliffedit.com/"

  livecheck do
    url "https://sweetpproductions.com/products/xliffeditor/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Xliff Editor.app"

  zap trash: [
    "~/Library/Application Scripts/com.sweetpproductions.Xliff-Editor",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.sweetpproductions.xliff-editor.sfl*",
    "~/Library/Containers/com.sweetpproductions.Xliff-Editor",
    "~/Library/Group Containers/*.com.sweetpproductions.Xliff-Editor",
  ]
end
