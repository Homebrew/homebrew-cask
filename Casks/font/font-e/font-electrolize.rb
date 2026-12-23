cask "font-electrolize" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/electrolize/Electrolize-Regular.ttf"
  name "Electrolize"
  desc "Geometric sans serif typeface by Gaslight"
  homepage "https://fonts.google.com/specimen/Electrolize"

  font "Electrolize-Regular.ttf"

  zap :not_required
end
