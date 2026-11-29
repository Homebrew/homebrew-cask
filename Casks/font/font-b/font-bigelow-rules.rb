cask "font-bigelow-rules" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigelowrules/BigelowRules-Regular.ttf"
  name "Bigelow Rules"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Bigelow+Rules"

  font "BigelowRules-Regular.ttf"

  zap :not_required
end
