cask "sentry-cli" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  os macos: "Darwin", linux: "Linux"

  version "3.8.4"
  sha256 arm:          "fb14923cff95ee5192459e56169b1278bcea575817702b549d3f9c34c25e09f4",
         intel:        "11689b71943f38ea669d53b539a6ce863eff21605e52243deca164893c04ed75",
         arm64_linux:  "9a0f5ac9a5366e7d96ba96c5bcc9af77d5680f54ebda6cf97cf130947de4e10b",
         x86_64_linux: "a5adb21837465fad4ac0b12648d2f8b82456cd55f2a80c293f6a342ee8b51374"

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
