cask "font-noto-sans-marchen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmarchen/NotoSansMarchen-Regular.ttf"
  name "Noto Sans Marchen"
  desc "Sans serif typeface for Marchen"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Marchen"

  font "NotoSansMarchen-Regular.ttf"

  zap :not_required
end
