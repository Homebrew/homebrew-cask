cask "font-amethysta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/amethysta/Amethysta-Regular.ttf"
  name "Amethysta"
  desc "Old-style serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Amethysta"

  font "Amethysta-Regular.ttf"

  zap :not_required
end
