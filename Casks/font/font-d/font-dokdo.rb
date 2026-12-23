cask "font-dokdo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dokdo/Dokdo-Regular.ttf"
  name "Dokdo"
  desc "Brush script display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Dokdo"

  font "Dokdo-Regular.ttf"

  zap :not_required
end
