cask "font-inspiration" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/inspiration/Inspiration-Regular.ttf"
  name "Inspiration"
  desc "Hand-lettered script with a bouncing baseline"
  homepage "https://fonts.google.com/specimen/Inspiration"

  font "Inspiration-Regular.ttf"

  zap :not_required
end
