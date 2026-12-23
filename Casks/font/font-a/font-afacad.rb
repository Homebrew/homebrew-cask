cask "font-afacad" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/afacad"
  name "Afacad"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Afacad"

  font "Afacad-Italic[wght].ttf"
  font "Afacad[wght].ttf"

  zap :not_required
end
