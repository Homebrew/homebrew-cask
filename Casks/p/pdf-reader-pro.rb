cask "pdf-reader-pro" do
  version "6.6.0"
  sha256 "f55ed79e974fb73546315edcdf8ae07652442c01a9f7271e30cc39623297e9fe"

  url "https://download.pdfreaderpro.com/download/mac/PDFReaderPro_v#{version}.dmg"
  name "PDF Reader Pro"
  desc "Read, annotate, edit, convert, create, OCR, fill forms and sign PDFs"
  homepage "https://www.pdfreaderpro.com/"

  livecheck do
    url "https://www.pdfreaderpro.com/downloads/pdfreaderprocast.xml"
    regex(/PDFReaderPro[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :sparkle do |items, regex|
      items.map { |item| item.url[regex, 1] }
    end
  end

  auto_updates true
  depends_on :macos

  app "PDF Reader Pro.app"

  uninstall launchctl: "com.brother.pdfreaderprofree.mac.PDFReaderProDMGHelper"

  zap trash: [
    "~/Library/Application Scripts/com.brother.pdfreaderprofree.mac.PDFReaderProDMGHelper",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.brother.pdfreaderprofree.mac.pdfreaderprodmghelper.sfl*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.brother.pdfreaderprofree.mac.sfl*",
    "~/Library/Application Support/com.brother.pdfreaderprofree.mac",
    "~/Library/Caches/com.brother.pdfreaderprofree.mac",
    "~/Library/Containers/com.brother.pdfreaderprofree.mac.PDFReaderProDMGHelper",
    "~/Library/HTTPStorages/com.brother.pdfreaderprofree.mac",
    "~/Library/Preferences/com.brother.pdfreaderprofree.mac.bookmarks.plist",
    "~/Library/Preferences/com.brother.pdfreaderprofree.mac.plist",
  ]
end
