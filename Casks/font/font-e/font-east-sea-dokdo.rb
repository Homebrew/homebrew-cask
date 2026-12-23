cask "font-east-sea-dokdo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eastseadokdo/EastSeaDokdo-Regular.ttf"
  name "East Sea Dokdo"
  desc "Handwritten typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/East+Sea+Dokdo"

  font "EastSeaDokdo-Regular.ttf"

  zap :not_required
end
