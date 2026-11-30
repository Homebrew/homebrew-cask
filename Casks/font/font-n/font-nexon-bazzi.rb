cask "font-nexon-bazzi" do
  version :latest
  sha256 :no_check

  url "https://brand.nexon.com/resources/NEXON_Bazzi.zip"
  name "NEXON Bazzi"
  name "넥슨 배찌체"
  desc "Korean display typeface based on Nexon’s Bazzi character"
  homepage "https://brand.nexon.com/ci-brand-guidelines/typeface"

  font "OFT/Bazzi OTF.otf"

  zap :not_required
end
