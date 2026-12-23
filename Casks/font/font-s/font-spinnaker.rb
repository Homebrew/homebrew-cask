cask "font-spinnaker" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/spinnaker/Spinnaker-Regular.ttf"
  name "Spinnaker"
  desc "Humanist sans serif typeface by Elena Albertoni"
  homepage "https://fonts.google.com/specimen/Spinnaker"

  font "Spinnaker-Regular.ttf"

  zap :not_required
end
