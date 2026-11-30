cask "font-noto-sans-nag-mundari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnagmundari/NotoSansNagMundari%5Bwght%5D.ttf"
  name "Noto Sans Nag Mundari"
  desc "Sans serif typeface for Nag Mundari"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Nag+Mundari"

  font "NotoSansNagMundari[wght].ttf"

  zap :not_required
end
