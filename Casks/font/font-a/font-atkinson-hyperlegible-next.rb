cask "font-atkinson-hyperlegible-next" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/atkinsonhyperlegiblenext"
  name "Atkinson Hyperlegible Next"
  desc "Expanded family of low-vision reading fonts with variable weights"
  homepage "https://fonts.google.com/specimen/Atkinson+Hyperlegible+Next"

  font "AtkinsonHyperlegibleNext-Italic[wght].ttf"
  font "AtkinsonHyperlegibleNext[wght].ttf"

  zap :not_required
end
