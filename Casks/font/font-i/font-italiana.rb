cask "font-italiana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/italiana/Italiana-Regular.ttf"
  name "Italiana"
  desc "Humanist sans serif typeface by Santiago Orozco"
  homepage "https://fonts.google.com/specimen/Italiana"

  font "Italiana-Regular.ttf"

  zap :not_required
end
