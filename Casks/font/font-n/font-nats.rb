cask "font-nats" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nats/NATS-Regular.ttf"
  name "NATS"
  desc "Telugu handwriting typeface for headings and invitations"
  homepage "https://fonts.google.com/specimen/NATS"

  font "NATS-Regular.ttf"

  zap :not_required
end
