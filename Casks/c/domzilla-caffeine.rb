cask "domzilla-caffeine" do
  version "1.6.4"
  sha256 "792cf299c193b6e82d12877129844b05df8f21d4165655d4567e60291c6bd5e7"

  url "https://github.com/domzilla/Caffeine/releases/download/v#{version}/Caffeine_#{version}.zip"
  name "Caffeine"
  desc "Utility that prevents the system from going to sleep"
  homepage "https://github.com/domzilla/Caffeine"

  conflicts_with cask: "caffeine"
  depends_on macos: ">= :big_sur"

  app "Caffeine.app"
end
