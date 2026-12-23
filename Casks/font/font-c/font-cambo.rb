cask "font-cambo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cambo/Cambo-Regular.ttf"
  name "Cambo"
  desc "Modern-face serif typeface"
  homepage "https://fonts.google.com/specimen/Cambo"

  font "Cambo-Regular.ttf"

  zap :not_required
end
