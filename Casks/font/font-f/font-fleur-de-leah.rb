cask "font-fleur-de-leah" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fleurdeleah/FleurDeLeah-Regular.ttf"
  name "Fleur De Leah"
  desc "Formal script with floral ornaments worked into the letters"
  homepage "https://fonts.google.com/specimen/Fleur+De+Leah"

  font "FleurDeLeah-Regular.ttf"

  zap :not_required
end
