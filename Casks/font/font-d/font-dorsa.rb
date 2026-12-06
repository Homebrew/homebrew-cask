cask "font-dorsa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dorsa/Dorsa-Regular.ttf"
  name "Dorsa"
  desc "Sans serif typeface by Santiago Orozco"
  homepage "https://fonts.google.com/specimen/Dorsa"

  font "Dorsa-Regular.ttf"

  zap :not_required
end
