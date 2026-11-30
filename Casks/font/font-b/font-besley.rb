cask "font-besley" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/besley"
  name "Besley"
  desc "Clarendon-style slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Besley"

  font "Besley-Italic[wght].ttf"
  font "Besley[wght].ttf"

  zap :not_required
end
