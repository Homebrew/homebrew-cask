cask "font-kosugi-maru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/kosugimaru/KosugiMaru-Regular.ttf"
  name "Kosugi Maru"
  desc "Rounded sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kosugi+Maru"

  font "KosugiMaru-Regular.ttf"

  zap :not_required
end
