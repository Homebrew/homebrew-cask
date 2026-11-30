cask "font-yaldevi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yaldevi/Yaldevi%5Bwght%5D.ttf"
  name "Yaldevi"
  desc "Neo-grotesque sans serif typeface for Sinhala and Latin"
  homepage "https://fonts.google.com/specimen/Yaldevi"

  font "Yaldevi[wght].ttf"

  zap :not_required
end
