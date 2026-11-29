cask "font-splash" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/splash/Splash-Regular.ttf"
  name "Splash"
  desc "Display script inspired by ink spatters from a ruling pen"
  homepage "https://fonts.google.com/specimen/Splash"

  font "Splash-Regular.ttf"

  zap :not_required
end
