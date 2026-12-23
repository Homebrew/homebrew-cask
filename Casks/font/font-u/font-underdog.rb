cask "font-underdog" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/underdog/Underdog-Regular.ttf"
  name "Underdog"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Underdog"

  font "Underdog-Regular.ttf"

  zap :not_required
end
