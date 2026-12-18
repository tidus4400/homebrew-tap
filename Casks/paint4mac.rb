cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.7"
  sha256 arm:   "25a31df4af71de2d1b17a6b5714fe62ace093453306cd2bba5d428615e9cda27",
         intel: "aba43080e3fe9bc2a78d91f0678a48e6b63bb9f5ad9473cbe88314d54aa2c0bf"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
