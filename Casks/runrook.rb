# Written by RunRook's release process from the release it just published. Don't edit it by hand:
# the next release replaces this file.
cask "runrook" do
  version "0.3.0"
  sha256 "4a824276e2525910eef9d213dd31d82d040f5a233658b7f774cb299e141d8f0d"

  url "https://github.com/Adineh55/RunRook/releases/download/v#{version}/RunRook-#{version}.dmg",
      verified: "github.com/Adineh55/RunRook/"
  name "RunRook"
  desc "See every AI coding agent on your computers in one app"
  homepage "https://runrook.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # RunRook updates itself (Sparkle, signed), so `brew upgrade` leaves it alone unless asked with --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "RunRook.app"

  # No zap: RunRook keeps your history and, with Remove completely, tells your other computers to
  # remove their helpers. Removing its data is that button's job, not a brew flag's.
  uninstall quit: "io.horizonpath.RunRook"
end
