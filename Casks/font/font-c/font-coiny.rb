cask "font-coiny" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/coiny/Coiny-Regular.ttf"
  name "Coiny"
  desc "Geometric sans serif display typeface by Marcelo Magalhães"
  homepage "https://fonts.google.com/specimen/Coiny"

  font "Coiny-Regular.ttf"

  zap :not_required
end
