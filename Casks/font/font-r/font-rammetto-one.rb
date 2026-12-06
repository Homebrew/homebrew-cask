cask "font-rammetto-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rammettoone/RammettoOne-Regular.ttf"
  name "Rammetto One"
  desc "Humanist sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Rammetto+One"

  font "RammettoOne-Regular.ttf"

  zap :not_required
end
