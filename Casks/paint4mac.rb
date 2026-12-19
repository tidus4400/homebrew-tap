cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.10"
  sha256 arm:   "8d557f04d414d7ad1c5cca245c19afa5480791112f5acca7c5fde2fc29fcd97b",
         intel: "1495b2caecc69ec6759210700054d07f188ca5ff78b3a59fd3d1ab32e5384147"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
