cask "font-albert-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/albertsans"
  name "Albert Sans"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Albert+Sans"

  font "AlbertSans-Italic[wght].ttf"
  font "AlbertSans[wght].ttf"

  zap :not_required
end
