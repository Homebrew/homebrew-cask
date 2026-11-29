cask "font-marck-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/marckscript/MarckScript-Regular.ttf"
  name "Marck Script"
  desc "Informal script typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Marck+Script"

  font "MarckScript-Regular.ttf"

  zap :not_required
end
