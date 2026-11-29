cask "font-reenie-beanie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/reeniebeanie/ReenieBeanie.ttf"
  name "Reenie Beanie"
  desc "Handwritten typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Reenie+Beanie"

  font "ReenieBeanie.ttf"

  zap :not_required
end
