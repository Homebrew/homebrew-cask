cask "font-nexon-maplestory" do
  version :latest
  sha256 :no_check

  url "https://brand.nexon.com/resources/NEXON_Maplestory.zip"
  name "NEXON Maplestory"
  name "넥슨 메이플스토리"
  desc "Korean display typeface based on lettering from MapleStory"
  homepage "https://brand.nexon.com/ci-brand-guidelines/typeface"

  font "OTF/Maplestory OTF Bold.otf"
  font "OTF/Maplestory OTF Light.otf"

  zap :not_required
end
