cask "font-miltonian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/miltonian/Miltonian-Regular.ttf"
  name "Miltonian"
  desc "Inline display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Miltonian"

  font "Miltonian-Regular.ttf"

  zap :not_required
end
