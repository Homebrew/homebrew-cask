cask "advanced-renamer" do
  arch arm: "arm", intel: "intel"

  version "4.30"
  sha256 arm:   "9206d176272cb72d48a5201a279dde98e6dfbd301d4746c0c5ec3f363cfb91a5",
         intel: "3638f4e1233d391b241a8d9e494399be86f02111c2576d768700e00b43bd4bd8"

  url "https://www.advancedrenamer.com/down/macos/#{arch}/AdvancedRenamer_#{version.dots_to_underscores}.dmg"
  name "Advanced Renamer"
  desc "Batch file renaming utility"
  homepage "https://www.advancedrenamer.com/"

  livecheck do
    url "https://www.advancedrenamer.com/download"
    regex(%r{href=.*?/#{arch}/AdvancedRenamer[._-]v?(\d+(?:[._]\d+)+)\.dmg}i)
    strategy :page_match do |page, regex|
      match = page.match(regex)
      next if match.blank?

      match[1].tr("_", ".")
    end
  end

  depends_on :macos

  app "Advanced Renamer.app"

  uninstall quit: "com.HulubuluSoftware.AdvancedRenamer"

  zap trash: [
    "~/Library/Application Support/Advanced Renamer",
    "~/Library/Caches/com.HulubuluSoftware.AdvancedRenamer",
    "~/Library/HTTPStorages/com.HulubuluSoftware.AdvancedRenamer",
    "~/Library/Saved Application State/com.HulubuluSoftware.AdvancedRenamer.savedState",
  ]
end
