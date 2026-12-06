cask "font-work-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/worksans"
  name "Work Sans"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Work+Sans"

  font "WorkSans-Italic[wght].ttf"
  font "WorkSans[wght].ttf"

  zap :not_required
end
