cask "font-bentham" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bentham/Bentham-Regular.ttf"
  name "Bentham"
  desc "Modern-face serif typeface by Ben Weiner"
  homepage "https://fonts.google.com/specimen/Bentham"

  font "Bentham-Regular.ttf"

  zap :not_required
end
