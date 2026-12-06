cask "font-gulim" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gulim/Gulim-Regular.ttf"
  name "Gulim"
  desc "Rounded Korean sans serif with proportional Latin letters"
  homepage "https://github.com/googlefonts/gulim"

  font "Gulim-Regular.ttf"

  zap :not_required
end
