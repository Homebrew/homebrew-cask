cask "font-noto-sans-deseret" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansdeseret/NotoSansDeseret-Regular.ttf"
  name "Noto Sans Deseret"
  desc "Sans serif typeface for Deseret"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Deseret"

  font "NotoSansDeseret-Regular.ttf"

  zap :not_required
end
