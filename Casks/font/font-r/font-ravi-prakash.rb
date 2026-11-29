cask "font-ravi-prakash" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/raviprakash/RaviPrakash-Regular.ttf"
  name "Ravi Prakash"
  desc "Display typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Ravi+Prakash"

  font "RaviPrakash-Regular.ttf"

  zap :not_required
end
