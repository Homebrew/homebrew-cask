cask "font-atomic-age" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/atomicage/AtomicAge-Regular.ttf"
  name "Atomic Age"
  desc "Display typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Atomic+Age"

  font "AtomicAge-Regular.ttf"

  zap :not_required
end
