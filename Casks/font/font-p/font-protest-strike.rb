cask "font-protest-strike" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/proteststrike/ProtestStrike-Regular.ttf"
  name "Protest Strike"
  desc "Neo-grotesque sans serif display typeface by Octavio Pardo"
  homepage "https://fonts.google.com/specimen/Protest+Strike"

  font "ProtestStrike-Regular.ttf"

  zap :not_required
end
