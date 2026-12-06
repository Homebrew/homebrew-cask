cask "font-actor" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/actor/Actor-Regular.ttf"
  name "Actor"
  desc "Humanist sans serif typeface by Thomas Junold"
  homepage "https://fonts.google.com/specimen/Actor"

  font "Actor-Regular.ttf"

  zap :not_required
end
