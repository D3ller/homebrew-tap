class DiscordAmRichpresent < Formula
  desc "Show your Apple Music track on Discord"
  homepage "https://github.com/D3ller/discord-am-rich-present"
  url "https://github.com/D3ller/discord-am-rich-present/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "3827a47f08770d951133d4ff2cb35cffab4226ebab85a607a33c3f2af3932f6b"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    system ENV.cc, "-fobjc-arc", "-framework", "Foundation", "-framework", "AppKit",
           *Dir["am-richpresent/am-richpresent/*.m"], "-o", "discord-am-richpresent"
    bin.install "discord-am-richpresent"
  end

  service do
    run opt_bin/"discord-am-richpresent"
    keep_alive true
    throttle_interval 30
    log_path var/"log/discord-am-richpresent.log"
    error_log_path var/"log/discord-am-richpresent.log"
  end

  test do
    assert_predicate bin/"discord-am-richpresent", :executable?
  end
end
