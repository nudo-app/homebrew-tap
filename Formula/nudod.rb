class Nudod < Formula
  desc "nudod, the server of nudo: the one process that writes the SQLite database and serves the HTTP API."
  homepage "https://github.com/nudo-app/nudo"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudod-aarch64-apple-darwin.tar.xz"
      sha256 "14a51c6a9e63f2ad9fbb0ddb5927581e308bd2988545babca8b1624d0a6670b9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudod-x86_64-apple-darwin.tar.xz"
      sha256 "1f8dc5e7c2eb065e5a9c112bb2e0df27d2cebc74279bd63f72a858b4ae98c8ca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3140d61129e8376277bedb59ccd980769c60ca7a84f9e65b7c4e474506be32b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8d73ce867681ffea0f2db8c0f97d91120903b017c27f5f97aeda3c926e6a04ad"
    end
  end
  license "AGPL-3.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "nudod"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudod"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudod"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudod"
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
