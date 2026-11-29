cask "font-rye" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rye/Rye-Regular.ttf"
  name "Rye"
  desc "Wood type-inspired display typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Rye"

  font "Rye-Regular.ttf"

  zap :not_required
end
