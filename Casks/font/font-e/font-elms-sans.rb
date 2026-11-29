cask "font-elms-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/elmssans"
  name "Elms Sans"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Elms+Sans"

  font "ElmsSans-Italic[wght].ttf"
  font "ElmsSans[wght].ttf"

  zap :not_required
end
