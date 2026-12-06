cask "font-bbh-bogle" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bbhbogle/BBHBogle-Regular.ttf"
  name "BBH Bogle"
  desc "Grotesque sans serif typeface by Studio DRAMA"
  homepage "https://fonts.google.com/specimen/BBH+Bogle"

  font "BBHBogle-Regular.ttf"

  zap :not_required
end
