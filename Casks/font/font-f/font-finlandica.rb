cask "font-finlandica" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/finlandica"
  name "Finlandica"
  desc "Sans serif typeface developed for Finland’s national visual identity"
  homepage "https://fonts.google.com/specimen/Finlandica"

  font "Finlandica-Italic[wght].ttf"
  font "Finlandica[wght].ttf"

  zap :not_required
end
