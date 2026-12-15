class Nudod < Formula
  desc "nudod, the server of nudo: the one process that writes the SQLite database and serves the HTTP API."
  homepage "https://github.com/nudo-app/nudo"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudod-aarch64-apple-darwin.tar.xz"
      sha256 "4b3de5205b9215bd0d26bf38c22ae2162d35cbaf99a56bc378c80889259279bf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudod-x86_64-apple-darwin.tar.xz"
      sha256 "b9803558c18d13e9cb4c9fb4fbfd0a0ac77f24221bd46e33c466d22a701c556c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7963f39303ddc7e6020e6dc746adac7566840fc8765b4334e49abe9ceb355684"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "10b67b3d87b3e4d90bf42ec3b7a1227daa875f91231dc9199616ca6cc3a421d2"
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
