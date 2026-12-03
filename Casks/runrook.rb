# Written by RunRook's release process from the release it just published. Don't edit it by hand:
# the next release replaces this file.
cask "runrook" do
  version "0.3.2"
  sha256 "d06ec531a3ae4271c2044b5607f74c186bbc32b433c5824fd141bbf512962429"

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
  depends_on macos: :sonoma

  # Only an app signed by RunRook's Developer ID team is installed, whatever this file's hash says, so a
  # changed cask can't hand out a differently signed app. A failing check stops the install.
  preflight do
    system_command "/usr/bin/codesign",
                   args: ["--verify", "--deep", "--strict",
                          "-R=anchor apple generic and certificate leaf[subject.OU] = \"B96DZZW55C\"",
                          staged_path/"RunRook.app"]
  end

  app "RunRook.app"
  binary "#{appdir}/RunRook.app/Contents/MacOS/runrookd", target: "runrook"

  # No zap: RunRook keeps your history and, with Remove completely, tells your other computers to
  # remove their helpers. Removing its data is that button's job, not a brew flag's.
  uninstall quit: "io.horizonpath.RunRook"
end
