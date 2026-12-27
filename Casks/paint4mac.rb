cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.11"
  sha256 arm:   "79211cef0451f89551dab14b45b407955451461201766948edfcc14c0b23c57a",
         intel: "e5dcb4306ecdc958f09fd9c8f897e0f2f8798b23494a28142ad6181d5f9a1d87"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
