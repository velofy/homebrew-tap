cask "troy" do
  version "1.1"

  on_arm do
    sha256 "2d516b90313d42d1a9e0a6cfa456a17fa5e96cbdf3bb28769927a6847d0ad83e"

    url "https://github.com/velofy/troy/releases/download/v#{version}/Troy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "868f20854ecc066c646017a04474d064784a053200dd66e06806bdd18a3f46f9"

    url "https://github.com/velofy/troy/releases/download/v#{version}/Troy-mac-x64.dmg"
  end

  name "Troy"
  desc "Browser an agent can actually read and drive"
  homepage "https://velofy.co/troy/"

  depends_on macos: :monterey

  app "Troy.app"

  # Troy is ad-hoc signed but not notarised, so Gatekeeper would otherwise
  # refuse the first launch and send people looking for the Control-click
  # trick. Installing through this tap is already an explicit act of trust in
  # the source, so the quarantine flag is cleared here instead.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Troy.app"]
  end

  uninstall quit: "com.anishfyi.troy"

  zap trash: [
    "~/Library/Application Support/Troy",
    "~/Library/Caches/com.anishfyi.troy",
    "~/Library/Preferences/com.anishfyi.troy.plist",
    "~/Library/Saved Application State/com.anishfyi.troy.savedState",
  ]
end
