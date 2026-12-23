cask "font-miama" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/miama/Miama-Regular.ttf"
  name "Miama"
  desc "Calligraphic handwriting typeface"
  homepage "https://fonts.google.com/specimen/Miama"

  font "Miama-Regular.ttf"

  zap :not_required
end
