cask "font-inclusive-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/inclusivesans"
  name "Inclusive Sans"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Inclusive+Sans"

  font "InclusiveSans-Italic[wght].ttf"
  font "InclusiveSans[wght].ttf"

  zap :not_required
end
