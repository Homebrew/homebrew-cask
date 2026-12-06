cask "font-iceland" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/iceland/Iceland-Regular.ttf"
  name "Iceland"
  desc "Display typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Iceland"

  font "Iceland-Regular.ttf"

  zap :not_required
end
