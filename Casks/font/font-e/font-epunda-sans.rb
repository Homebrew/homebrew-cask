cask "font-epunda-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/epundasans"
  name "Epunda Sans"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Epunda+Sans"

  font "EpundaSans-Italic[wght].ttf"
  font "EpundaSans[wght].ttf"

  zap :not_required
end
