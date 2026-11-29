cask "font-bayon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bayon/Bayon-Regular.ttf"
  name "Bayon"
  desc "Sans serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Bayon"

  font "Bayon-Regular.ttf"

  zap :not_required
end
