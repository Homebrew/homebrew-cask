cask "font-forum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/forum/Forum-Regular.ttf"
  name "Forum"
  desc "Modern-face serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Forum"

  font "Forum-Regular.ttf"

  zap :not_required
end
