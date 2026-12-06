cask "font-gideon-roman" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gideonroman/GideonRoman-Regular.ttf"
  name "Gideon Roman"
  desc "Text typeface based on classical Roman letterforms"
  homepage "https://fonts.google.com/specimen/Gideon+Roman"

  font "GideonRoman-Regular.ttf"

  zap :not_required
end
