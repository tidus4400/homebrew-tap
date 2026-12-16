cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.4"
  sha256 arm:   "724b5c801d06f25aa0174a657b9a4b83888aa2bec9a88b5997a3ccb4e04d9d01",
         intel: "5f8247e5e096d7830eed76d34dfc18ea0680e0ad706a461809d70a7dec906f1a"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
