cask "font-noto-sans-masaram-gondi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmasaramgondi/NotoSansMasaramGondi-Regular.ttf"
  name "Noto Sans Masaram Gondi"
  desc "Sans serif typeface for Masaram Gondi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Masaram+Gondi"

  font "NotoSansMasaramGondi-Regular.ttf"

  zap :not_required
end
