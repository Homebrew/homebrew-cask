cask "font-twilio-sans-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/twilio/twilio-sans-mono/raw/main/Twilio-Sans-Mono.zip"
  name "Twilio Sans Mono"
  desc "Monospaced programming typeface from Twilio"
  homepage "https://github.com/twilio/twilio-sans-mono"

  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Bold.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-BoldItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Extrabold.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-ExtraboldItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Heavy.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-HeavyItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Light.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-LightItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Medium.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-MediumItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Regular.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-RegularItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Retina.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-RetinaItl.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-Semibold.otf"
  font "Twilio-Sans-Mono/OTF/TwilioSansMono-SemiboldItl.otf"

  zap :not_required
end
