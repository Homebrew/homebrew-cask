cask "font-sail" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sail/Sail-Regular.ttf"
  name "Sail"
  desc "Display typeface by Miguel Hernandez"
  homepage "https://fonts.google.com/specimen/Sail"

  font "Sail-Regular.ttf"

  zap :not_required
end
