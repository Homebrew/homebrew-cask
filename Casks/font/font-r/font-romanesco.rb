cask "font-romanesco" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/romanesco/Romanesco-Regular.ttf"
  name "Romanesco"
  desc "Formal script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Romanesco"

  font "Romanesco-Regular.ttf"

  zap :not_required
end
