cask "font-sedgwick-ave" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sedgwickave/SedgwickAve-Regular.ttf"
  name "Sedgwick Ave"
  desc "Handwritten typeface by Pedro Vergani and Kevin Burke"
  homepage "https://fonts.google.com/specimen/Sedgwick+Ave"

  font "SedgwickAve-Regular.ttf"

  zap :not_required
end
