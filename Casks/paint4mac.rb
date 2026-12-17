cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.6"
  sha256 arm:   "87b645c260de19a1e7e657c16bd7d96428f759c3f69eec9026e5652908ddfc92",
         intel: "77e76dcd35b21856d36918a19c731bc919a94b428130c8870bf1f45767dc9487"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
