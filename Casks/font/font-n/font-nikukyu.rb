cask "font-nikukyu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nikukyu/Nikukyu-Regular.ttf"
  name "Nikukyu"
  desc "Japanese display typeface with strokes inspired by cat paw pads"
  homepage "https://fonts.google.com/specimen/Nikukyu"

  font "Nikukyu-Regular.ttf"

  zap :not_required
end
