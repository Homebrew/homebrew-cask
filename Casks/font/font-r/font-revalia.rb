cask "font-revalia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/revalia/Revalia-Regular.ttf"
  name "Revalia"
  desc "Display typeface by Johan Kallas and Mihkel Virkus"
  homepage "https://fonts.google.com/specimen/Revalia"

  font "Revalia-Regular.ttf"

  zap :not_required
end
