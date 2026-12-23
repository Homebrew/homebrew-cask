cask "font-solitreo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/solitreo/Solitreo-Regular.ttf"
  name "Solitreo"
  desc "Brush script typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Solitreo"

  font "Solitreo-Regular.ttf"

  zap :not_required
end
