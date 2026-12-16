class Ripcord < Formula
  desc "Back up iCloud Photos and iCloud Drive to local/NAS/S3"
  homepage "https://github.com/thesmokinator/ripcord"
  url "https://github.com/thesmokinator/ripcord/releases/download/v0.2.0/ripcord-v0.2.0-macos-universal.tar.gz"
  version "0.2.0"
  sha256 "04cb6811b86a4185da0c9fd33bfd94041d1bb236c2301c546c025e0d5e7a0d5d"
  license "MIT"

  depends_on macos: ">= :ventura"

  def install
    bin.install "ripcord"
  end

  test do
    assert_match "ripcord #{version}", shell_output("#{bin}/ripcord --version")
  end
end
