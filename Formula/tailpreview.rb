# typed: strict
# frozen_string_literal: true

# This file is generated from Tailpreview release checksums. DO NOT EDIT.
class Tailpreview < Formula
  desc "Private HTTPS previews for localhost services over Tailscale Serve"
  homepage "https://github.com/JhumanJ/tailpreview"
  version "0.1.1"
  license "MIT"

  depends_on "caddy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_arm64.tar.gz"
      sha256 "6ded35422fed0c9bfc8a497572339d42e9b137861ffac0beaf40f3e76c74a98e"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_amd64.tar.gz"
      sha256 "e6d8f3d234bd54c27657f6efef21e71fd702528a41585cc1cb5086f0a5ef4587"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_arm64.tar.gz"
      sha256 "2aaa0f48e7cb53122951b8272eaaa83a0931e2fc5b6c3d611b0124e2c311a0b1"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_amd64.tar.gz"
      sha256 "788b172ab0f7e7cc7047be58fcd290999c869178e6881e53faa8edc2e07efd01"
    end
  end

  def install
    bin.install "tailpreview"
  end

  def caveats
    <<~EOS
      Tailscale must be installed, connected, and available on PATH.

      Verify the local prerequisites with:
        tailpreview doctor

      Optional automatic expiry cleanup:
        tailpreview service install
    EOS
  end

  test do
    assert_match "tailpreview #{version}", shell_output("#{bin}/tailpreview version")
  end
end
