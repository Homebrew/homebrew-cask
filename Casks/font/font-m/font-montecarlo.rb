cask "font-montecarlo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/montecarlo/MonteCarlo-Regular.ttf"
  name "MonteCarlo"
  desc "Formal joined script with a shallow slant and optional flourishes"
  homepage "https://fonts.google.com/specimen/MonteCarlo"

  font "MonteCarlo-Regular.ttf"

  zap :not_required
end
