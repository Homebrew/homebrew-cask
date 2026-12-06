cask "font-nova-round" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novaround/NovaRound.ttf"
  name "Nova Round"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Nova+Round"

  font "NovaRound.ttf"

  zap :not_required
end
