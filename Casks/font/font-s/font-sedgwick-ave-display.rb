cask "font-sedgwick-ave-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sedgwickavedisplay/SedgwickAveDisplay-Regular.ttf"
  name "Sedgwick Ave Display"
  desc "Handwritten typeface by Pedro Vergani and Kevin Burke"
  homepage "https://fonts.google.com/specimen/Sedgwick+Ave+Display"

  font "SedgwickAveDisplay-Regular.ttf"

  zap :not_required
end
