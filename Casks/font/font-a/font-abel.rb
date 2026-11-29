cask "font-abel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/abel/Abel-Regular.ttf"
  name "Abel"
  desc "Sans serif typeface by MADType"
  homepage "https://fonts.google.com/specimen/Abel"

  font "Abel-Regular.ttf"

  zap :not_required
end
