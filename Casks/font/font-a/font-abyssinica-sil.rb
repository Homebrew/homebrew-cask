cask "font-abyssinica-sil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/abyssinicasil/AbyssinicaSIL-Regular.ttf"
  name "Abyssinica SIL"
  desc "Serif typeface for Ethiopic and Latin"
  homepage "https://fonts.google.com/specimen/Abyssinica+SIL"

  font "AbyssinicaSIL-Regular.ttf"

  zap :not_required
end
