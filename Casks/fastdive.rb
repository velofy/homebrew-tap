cask "fastdive" do
  version "1.9.1"
  sha256 "e5e26d8d46463f27f729d92cd68a14f43aee867e8181289b9043a8c1053c1138"

  url "https://github.com/velofy/fastdive/releases/download/v#{version}/Fastdive-mac.dmg"
  name "Fastdive"
  desc "Voice companion that sees your screen and does what you say"
  homepage "https://fastdive.velofy.co/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Fastdive.app"

  # Fastdive is signed with its own key but not notarised, so Gatekeeper would
  # otherwise refuse the first launch. Installing through this tap is already
  # an explicit act of trust in the source, so the quarantine flag is cleared
  # here instead, as for the other apps.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Fastdive.app"]
  end

  uninstall quit: "co.velofy.fastdive"

  zap trash: [
    "~/Library/Application Support/Fastdive",
    "~/Library/Preferences/co.velofy.fastdive.plist",
  ]
end
