cask "font-kumar-one-outline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kumaroneoutline/KumarOneOutline-Regular.ttf"
  name "Kumar One Outline"
  desc "Modern-face serif display typeface by Indian Type Foundry"
  homepage "https://fonts.google.com/specimen/Kumar+One+Outline"

  font "KumarOneOutline-Regular.ttf"

  zap :not_required
end
