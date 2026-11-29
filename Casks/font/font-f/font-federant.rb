cask "font-federant" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/federant/Federant-Regular.ttf"
  name "Federant"
  desc "Display typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Federant"

  font "Federant-Regular.ttf"

  zap :not_required
end
