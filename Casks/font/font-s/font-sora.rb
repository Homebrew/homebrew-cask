cask "font-sora" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sora/Sora%5Bwght%5D.ttf"
  name "Sora"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Sora"

  font "Sora[wght].ttf"

  zap :not_required
end
