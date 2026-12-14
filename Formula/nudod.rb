class Nudod < Formula
  desc "nudod, the server of nudo: the one process that writes the SQLite database and serves the HTTP API."
  homepage "https://github.com/nudo-app/nudo"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudod-aarch64-apple-darwin.tar.xz"
      sha256 "3fc1f88333a96bed4c74d6d49c095303909f8951b00d7329f981ea8d0e33fecd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudod-x86_64-apple-darwin.tar.xz"
      sha256 "3a60faaa315f67888f6480d65ea3dc3e1b483ff0ca8c44fbaf5ab06a5133bff9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "66ef686b9cecddf98cabbd9af2e6876fed69187a918b95129a340bf7076898ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c40c0e2dbac3228fc2d093f29716bce91e42f0f0dd0bd33c18ba1a5ece5466b8"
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
