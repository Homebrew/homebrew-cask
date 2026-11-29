cask "font-kenia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kenia/Kenia-Regular.ttf"
  name "Kenia"
  desc "Stencil typeface by Julia Petretta"
  homepage "https://fonts.google.com/specimen/Kenia"

  font "Kenia-Regular.ttf"

  zap :not_required
end
