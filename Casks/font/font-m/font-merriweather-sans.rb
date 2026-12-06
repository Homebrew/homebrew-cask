cask "font-merriweather-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/merriweathersans"
  name "Merriweather Sans"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Merriweather+Sans"

  font "MerriweatherSans-Italic[wght].ttf"
  font "MerriweatherSans[wght].ttf"

  zap :not_required
end
