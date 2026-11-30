cask "font-nexon-lv2-gothic" do
  version :latest
  sha256 :no_check

  url "https://brand.nexon.com/resources/NEXON_Lv2_Gothic.zip"
  name "NEXON Lv.2 Gothic"
  name "넥슨 Lv.2 고딕"
  desc "Korean Gothic typeface designed for Nexon games"
  homepage "https://brand.nexon.com/ci-brand-guidelines/typeface"

  font "OTF/NEXON Lv2 Gothic OTF Bold.otf"
  font "OTF/NEXON Lv2 Gothic OTF Light.otf"
  font "OTF/NEXON Lv2 Gothic OTF Medium.otf"
  font "OTF/NEXON Lv2 Gothic OTF.otf"

  zap :not_required
end
