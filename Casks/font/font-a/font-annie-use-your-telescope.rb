cask "font-annie-use-your-telescope" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/annieuseyourtelescope/AnnieUseYourTelescope-Regular.ttf"
  name "Annie Use Your Telescope"
  desc "Handwritten typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Annie+Use+Your+Telescope"

  font "AnnieUseYourTelescope-Regular.ttf"

  zap :not_required
end
