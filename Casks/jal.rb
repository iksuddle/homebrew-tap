cask "jal" do
  version "0.1.0"
  sha256 "0feae7efe5cf44958d347b2ea9a997b2fb1ccb4d2c85e761e36541c29691e326"

  url "https://github.com/iksuddle/jal/releases/download/v#{version}/Jal-#{version}-arm64.zip"
  name "Jal"
  desc "Minimal app launcher"
  homepage "https://github.com/iksuddle/jal"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Jal.app"

  uninstall quit: "app.jal.launcher"

  zap trash: "~/Library/Preferences/app.jal.launcher.plist"
end
