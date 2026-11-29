cask "font-julius-sans-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/juliussansone/JuliusSansOne-Regular.ttf"
  name "Julius Sans One"
  desc "Glyphic sans serif typeface by Luciano Vergara"
  homepage "https://fonts.google.com/specimen/Julius+Sans+One"

  font "JuliusSansOne-Regular.ttf"

  zap :not_required
end
