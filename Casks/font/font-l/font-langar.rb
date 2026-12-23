cask "font-langar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/langar/Langar-Regular.ttf"
  name "Langar"
  desc "Display typeface for Gurmukhi and Latin"
  homepage "https://fonts.google.com/specimen/Langar"

  font "Langar-Regular.ttf"

  zap :not_required
end
