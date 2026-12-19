cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.9"
  sha256 arm:   "dbe044e9ba8dbdc3d29b95e2aebd36340ac2bec7ffab6df9067ef66aa807d13a",
         intel: "d273c8023f0d25b88dc4d60d873c0d1cd4707771ffae95ad2e14381b7ffde353"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
