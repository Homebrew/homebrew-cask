cask "font-ovo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ovo/Ovo-Regular.ttf"
  name "Ovo"
  desc "Venetian serif typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Ovo"

  font "Ovo-Regular.ttf"

  zap :not_required
end
