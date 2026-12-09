class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.8/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e8001c65ac1d5a19d3a28a61202e5008ae047622e25ac82fbcc6846b7b448837"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.8/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5f54c660c82bf0336e140cead75bf59437b138c4d1b1e03c9323b63f106b70e1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.8/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b3d7157955cc63d6d0bad5b1fb3ab5c99a3a0d9f21538388323c826ec91fad8"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.8/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dac76268531dc373c9a9c7c4eb39a673d6fcdc3c1e03cdda7ebbda6cdb7b3a46"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "op"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
