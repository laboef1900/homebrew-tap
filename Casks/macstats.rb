# Homebrew cask for macstats (secondary distribution channel; VISION §3).
#
# Publish this to a tap (e.g. laboef1900/homebrew-tap) so users can:
#   brew install --cask laboef1900/tap/macstats
#
# @ai-warning: `version` and `sha256` are NOT updated by any automation — `release.yml` builds and
# publishes the DMG and stops there. Update both by hand AFTER the release is published, taking the
# checksum from the published asset (`gh release download vX.Y.Z --pattern '*.dmg'`), never from a
# local build: the two differ, because the bundle embeds a build timestamp.
cask "macstats" do
  version "0.17.0"
  sha256 "c405c73be0df63cefc9587c61fb732e56c9ed359e89dc424c76a4db91da6c3c7"

  url "https://github.com/laboef1900/macstats/releases/download/v#{version}/macstats-#{version}.dmg"
  name "macstats"
  desc "Lightweight native macOS menu bar system stats"
  homepage "https://github.com/laboef1900/macstats"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "macstats.app"

  zap trash: [
    "~/Library/Application Support/macstats",
  ]
end
