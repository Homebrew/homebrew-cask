cask "font-bonbon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bonbon/Bonbon-Regular.ttf"
  name "Bonbon"
  desc "Handwritten typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Bonbon"

  font "Bonbon-Regular.ttf"

  zap :not_required
end
