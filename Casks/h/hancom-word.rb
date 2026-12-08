cask "hancom-word" do
  version "12.30.0.6589"
  sha256 :no_check

  url "https://cdn.hancom.com/upd/HwpMac2022/HancomOfficeHWPGeneral/HancomOfficeHWPGeneral.pkg"
  name "Hacom Word Processor"
  desc "Word processor"
  homepage "https://office.hancom.com/"

  livecheck do
    url "https://cdn.hancom.com/upd/HwpMac2022/HancomOfficeHWPGeneral/hupdate_mac.ini"
    regex(/hwp_mac.*?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  pkg "HancomOfficeHWPGeneral.pkg"

  uninstall quit:    "com.hancom.office.hwp#{version.major}.mac.general",
            pkgutil: "com.hancom.office.hwp#{version.major}.mac.general"

  zap trash: [
    "~/Library/Application Scripts/com.hancom.office.hwp*.mac.general.HwpQLExt*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hancom.office.hwp*.mac.general.sfl*",
    "~/Library/Caches/com.hancom.office.hwp*.mac.general",
    "~/Library/Containers/com.hancom.office.hwp*.mac.general.HwpQLExt*",
    "~/Library/HTTPStorages/com.hancom.office.hwp*.mac.general",
    "~/Library/HTTPStorages/com.hancom.office.hwp*.mac.general.binarycookies",
    "~/Library/Preferences/com.hancom.office.hwp*.mac.general.plist",
    "~/Library/Saved Application State/com.hancom.office.hwp*.mac.general.savedState",
    "~/Library/WebKit/com.hancom.office.hwp*.mac.general",
  ]
end
