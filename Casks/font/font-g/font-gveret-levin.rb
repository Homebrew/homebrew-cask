cask "font-gveret-levin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gveretlevin/GveretLevin-Regular.ttf"
  name "Gveret Levin"
  desc "Handwritten typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Gveret+Levin"

  font "GveretLevin-Regular.ttf"

  zap :not_required
end
