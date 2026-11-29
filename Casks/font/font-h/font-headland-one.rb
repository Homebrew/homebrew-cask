cask "font-headland-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/headlandone/HeadlandOne-Regular.ttf"
  name "Headland One"
  desc "Venetian serif typeface by Gary Lonergan"
  homepage "https://fonts.google.com/specimen/Headland+One"

  font "HeadlandOne-Regular.ttf"

  zap :not_required
end
