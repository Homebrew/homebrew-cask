cask "font-unifrakturcook" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/unifrakturcook/UnifrakturCook-Bold.ttf"
  name "UnifrakturCook"
  desc "Blackletter typeface by j. 'mach' wust"
  homepage "https://fonts.google.com/specimen/UnifrakturCook"

  font "UnifrakturCook-Bold.ttf"

  zap :not_required
end
