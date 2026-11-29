cask "font-fuggles" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fuggles/Fuggles-Regular.ttf"
  name "Fuggles"
  desc "Scribbled handwriting font with alternate letterforms"
  homepage "https://fonts.google.com/specimen/Fuggles"

  font "Fuggles-Regular.ttf"

  zap :not_required
end
