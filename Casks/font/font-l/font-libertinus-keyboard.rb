cask "font-libertinus-keyboard" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/libertinuskeyboard/LibertinusKeyboard-Regular.ttf"
  name "Libertinus Keyboard"
  desc "Symbol font for drawing labelled keyboard keys"
  homepage "https://fonts.google.com/specimen/Libertinus+Keyboard"

  font "LibertinusKeyboard-Regular.ttf"

  zap :not_required
end
