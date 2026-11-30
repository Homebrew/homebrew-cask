cask "font-allerta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/allerta/Allerta-Regular.ttf"
  name "Allerta"
  desc "Sans serif typeface by Matt McInerney"
  homepage "https://fonts.google.com/specimen/Allerta"

  font "Allerta-Regular.ttf"

  zap :not_required
end
