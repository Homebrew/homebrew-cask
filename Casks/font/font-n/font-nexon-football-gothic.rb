cask "font-nexon-football-gothic" do
  version :latest
  sha256 :no_check

  url "https://brand.nexon.com/resources/NEXON_Football_Gothic.zip"
  name "NEXON Football Gothic"
  name "넥슨 풋볼 고딕"
  desc "Korean sports display typeface from Nexon"
  homepage "https://brand.nexon.com/ci-brand-guidelines/typeface"

  font "OTF/NEXON Football Gothic B.otf"
  font "OTF/NEXON Football Gothic L.otf"

  zap :not_required
end
