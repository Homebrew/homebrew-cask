cask "font-orbitron" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf"
  name "Orbitron"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Orbitron"

  font "Orbitron[wght].ttf"

  zap :not_required
end
