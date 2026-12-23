cask "font-gotu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gotu/Gotu-Regular.ttf"
  name "Gotu"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Gotu"

  font "Gotu-Regular.ttf"

  zap :not_required
end
