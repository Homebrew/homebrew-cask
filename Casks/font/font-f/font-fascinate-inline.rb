cask "font-fascinate-inline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fascinateinline/FascinateInline-Regular.ttf"
  name "Fascinate Inline"
  desc "Inline display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Fascinate+Inline"

  font "FascinateInline-Regular.ttf"

  zap :not_required
end
