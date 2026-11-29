cask "font-nuosu-sil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nuosusil/NuosuSIL-Regular.ttf"
  name "Nuosu SIL"
  desc "Sans serif typeface for Yi and Latin"
  homepage "https://fonts.google.com/specimen/Nuosu+SIL"

  font "NuosuSIL-Regular.ttf"

  zap :not_required
end
