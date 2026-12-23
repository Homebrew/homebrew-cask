cask "font-puppies-play" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/puppiesplay/PuppiesPlay-Regular.ttf"
  name "Puppies Play"
  desc "Connected script with a bouncing baseline for children’s lettering"
  homepage "https://fonts.google.com/specimen/Puppies+Play"

  font "PuppiesPlay-Regular.ttf"

  zap :not_required
end
