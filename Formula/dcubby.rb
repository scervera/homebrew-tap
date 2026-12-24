# Homebrew formula for the dcubby command. The release workflow fills in the version and
# checksum and commits the result to the scervera/homebrew-tap repository as
# Formula/dcubby.rb, so that: brew install scervera/tap/dcubby
class Dcubby < Formula
  desc "Install, upgrade and run a self-hosted D-cubby digital asset library"
  homepage "https://www.d-cubby.com"
  url "https://github.com/scervera/d-cubby/releases/download/v0.12.5/d-cubby-0.12.5.tar.gz"
  sha256 "c126a710d4d0a77b7190341b557b87a821af4d44618da199ecd21d38fc4e6477"
  license "PolyForm-Noncommercial-1.0.0"

  def install
    libexec.install Dir["*"], ".env.example"
    bin.install_symlink libexec/"dcubby"
  end

  def caveats
    <<~EOS
      D-cubby runs in Docker: install Docker Desktop or OrbStack first.
      Then install D-cubby (asks a few questions):
        dcubby install
      Upgrade later with:
        dcubby upgrade
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/dcubby version --short").strip
  end
end
