cask "sentry-cli" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  os macos: "Darwin", linux: "Linux"

  version "3.8.3"
  sha256 arm:          "fa84d80d8b5cd7f03ded6a144224ff62da39b1149e5c65fe594adabb6a7eaeef",
         intel:        "46b89becaacf4f23975d77c752b4d34820a6e902a072fcffb8093cd192dd61ba",
         arm64_linux:  "6ee731f3234e7c0fc2b427201cb98ef3042159752adb8c7de3c669e4eef2076f",
         x86_64_linux: "121b4e2464352b77a4c6883b0763a04f829c2ac721d10636b005b1f00aeedf4a"

  url "https://github.com/getsentry/sentry-cli/releases/download/#{version}/sentry-cli-#{os}-#{arch}"
  name "Sentry CLI"
  desc "Command-line utility to interact with Sentry"
  homepage "https://docs.sentry.io/cli/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "sentry-cli-#{os}-#{arch}", target: "sentry-cli"

  zap trash: "~/.sentryclirc"
end
