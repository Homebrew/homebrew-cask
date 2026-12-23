cask "font-graduate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/graduate/Graduate-Regular.ttf"
  name "Graduate"
  desc "Slab serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Graduate"

  font "Graduate-Regular.ttf"

  zap :not_required
end
