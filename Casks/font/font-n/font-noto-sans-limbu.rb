cask "font-noto-sans-limbu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslimbu/NotoSansLimbu-Regular.ttf"
  name "Noto Sans Limbu"
  desc "Sans serif typeface for Limbu"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Limbu"

  font "NotoSansLimbu-Regular.ttf"

  zap :not_required
end
