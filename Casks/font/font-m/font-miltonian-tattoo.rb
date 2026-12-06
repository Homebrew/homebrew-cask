cask "font-miltonian-tattoo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/miltoniantattoo/MiltonianTattoo-Regular.ttf"
  name "Miltonian Tattoo"
  desc "Display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Miltonian+Tattoo"

  font "MiltonianTattoo-Regular.ttf"

  zap :not_required
end
