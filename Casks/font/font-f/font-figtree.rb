cask "font-figtree" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/figtree"
  name "Figtree"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Figtree"

  font "Figtree-Italic[wght].ttf"
  font "Figtree[wght].ttf"

  zap :not_required
end
