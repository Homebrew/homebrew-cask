cask "font-mingzat" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mingzat/Mingzat-Regular.ttf"
  name "Mingzat"
  desc "Neo-grotesque sans serif typeface for Lepcha and Latin"
  homepage "https://fonts.google.com/specimen/Mingzat"

  font "Mingzat-Regular.ttf"

  zap :not_required
end
