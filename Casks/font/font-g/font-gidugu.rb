cask "font-gidugu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gidugu/Gidugu-Regular.ttf"
  name "Gidugu"
  desc "Grotesque sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Gidugu"

  font "Gidugu-Regular.ttf"

  zap :not_required
end
