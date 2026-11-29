cask "font-neonderthaw" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/neonderthaw/Neonderthaw-Regular.ttf"
  name "Neonderthaw"
  desc "Single-weight script drawn to resemble neon tube lettering"
  homepage "https://fonts.google.com/specimen/Neonderthaw"

  font "Neonderthaw-Regular.ttf"

  zap :not_required
end
