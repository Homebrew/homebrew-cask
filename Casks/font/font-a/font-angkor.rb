cask "font-angkor" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/angkor/Angkor-Regular.ttf"
  name "Angkor"
  desc "Display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Angkor"

  font "Angkor-Regular.ttf"

  zap :not_required
end
