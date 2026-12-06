cask "font-contrail-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/contrailone/ContrailOne-Regular.ttf"
  name "Contrail One"
  desc "Humanist sans serif display typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Contrail+One"

  font "ContrailOne-Regular.ttf"

  zap :not_required
end
