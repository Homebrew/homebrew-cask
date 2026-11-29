cask "font-wellfleet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wellfleet/Wellfleet-Regular.ttf"
  name "Wellfleet"
  desc "Humanist slab serif typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Wellfleet"

  font "Wellfleet-Regular.ttf"

  zap :not_required
end
