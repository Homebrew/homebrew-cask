cask "font-nova-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novascript/NovaScript-Regular.ttf"
  name "Nova Script"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Nova+Script"

  font "NovaScript-Regular.ttf"

  zap :not_required
end
