cask "font-noto-sans-indic-siyaq-numbers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansindicsiyaqnumbers/NotoSansIndicSiyaqNumbers-Regular.ttf"
  name "Noto Sans Indic Siyaq Numbers"
  desc "Font for Indic Siyaq numerals used in historical accounts"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Indic+Siyaq+Numbers"

  font "NotoSansIndicSiyaqNumbers-Regular.ttf"

  zap :not_required
end
