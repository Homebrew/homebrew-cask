cask "font-bpmf-huninn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bpmfhuninn/BpmfHuninn-Regular.ttf"
  name "Bpmf Huninn"
  desc "Rounded Traditional Chinese typeface annotated with Bopomofo pronunciations"
  homepage "https://fonts.google.com/specimen/Bpmf+Huninn"

  font "BpmfHuninn-Regular.ttf"

  zap :not_required
end
