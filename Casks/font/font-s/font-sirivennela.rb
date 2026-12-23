cask "font-sirivennela" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sirivennela/Sirivennela-Regular.ttf"
  name "Sirivennela"
  desc "Sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Sirivennela"

  font "Sirivennela-Regular.ttf"

  zap :not_required
end
