cask "font-huninn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/huninn/Huninn-Regular.ttf"
  name "Huninn"
  desc "Rounded sans serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Huninn"

  font "Huninn-Regular.ttf"

  zap :not_required
end
