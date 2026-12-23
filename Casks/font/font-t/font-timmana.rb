cask "font-timmana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/timmana/Timmana-Regular.ttf"
  name "Timmana"
  desc "Humanist sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Timmana"

  font "Timmana-Regular.ttf"

  zap :not_required
end
