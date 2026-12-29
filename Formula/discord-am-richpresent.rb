class DiscordAmRichpresent < Formula
  desc "Show your Apple Music track on Discord"
  homepage "https://github.com/D3ller/discord-am-rich-present"
  url "https://github.com/D3ller/discord-am-rich-present/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "df884f71ff9c5e697fa5dd4cd5dada7ab53d671a465475b7434b1521328be0b2"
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
