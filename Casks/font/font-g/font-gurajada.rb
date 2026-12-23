cask "font-gurajada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gurajada/Gurajada-Regular.ttf"
  name "Gurajada"
  desc "Humanist sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Gurajada"

  font "Gurajada-Regular.ttf"

  zap :not_required
end
