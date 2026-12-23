cask "font-nexon-kart-gothic" do
  version :latest
  sha256 :no_check

  url "https://brand.nexon.com/resources/NEXON_Kart_Gothic.zip"
  name "NEXON Kart Gothic"
  name "넥슨 카트 고딕"
  desc "Korean display typeface based on Nexon’s KartRider game"
  homepage "https://brand.nexon.com/ci-brand-guidelines/typeface"

  font "OTF/ALL/NEXON Kart Gothic OTF Bold.otf"
  font "OTF/ALL/NEXON Kart Gothic OTF ExtraBold.otf"
  font "OTF/ALL/NEXON Kart Gothic OTF Medium.otf"

  zap :not_required
end
