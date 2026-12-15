Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352405;
	b=vh81vs/C3iuJMTXweQvBJXt3Jn+QTGsSD9wlUJTdjtwAK334f5mnq85l4FMJgii3zBMa
	 JdmKK+yxDJ3jRMyL26cmU5BG768whW+CVqxVXKO2AAhWxwgnCVT9Oms2Rg1if5ewie5Uf
	 x0nQxNNPU6faNuXUR0HMcvAUcZcCIn0l+Qjm5oetanmeKXY5dPSL2+9hBmB4Xe2GZKaEY
	 hvSw+pRreiKi8TB/ueGip8cUA8Rsx4rA2LBR8ktt7RZewmamCmI98grVx5Svoo7DYlPM1
	 EJfVvoaMujjHJk4yOIkWPFBGkdlWp3awkkWRkFA696G2aI1wm2DkCrwCHh+Khiu+q/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=M+LNCHbwf1DeVnwlT2RXi4lq7tLmorPgLXsgvpsFEaY=;
	b=V0wQY5cztS2JZyztffx5KY1r0BqxzoKh1NFxC1PSDyMuWq7rsdJ7rBpS6EUq/urBfGdl
	 XhfrEq299UOilR7ToF8Oabit4pR6kUBc0hoRNkYOyRdDlnb8Heff3P9c2n/gNfWevJvDx
	 Y8P7seZQf0xk29O5dskYrPNh93GO2pA/rre+aId6fCg+/bbeAQxFu1R+GyOCKt22zKHyM
	 bxVrKDeHIFDchcouejjxGPSbTO4F17mgxiwWHBaowtCwu+2xR5r1UuLJfxgou+JHksUiq
	 fm4LgB0eVsjBZiOoXFFteYhe+hKYYClMKXGkkFxTYxSPNYGJrD9SdETfamcWOZskkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/rF2jdP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64438606A31D;
	Tue, 15 Dec 2026 16:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/rF2jdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2643F1F00936;
	Tue, 15 Dec 2026 16:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352404;
	bh=M+LNCHbwf1DeVnwlT2RXi4lq7tLmorPgLXsgvpsFEaY=;
	h=From:To:Cc:Subject:Date;
	b=F/rF2jdPTA6I6eUEY+DO37p+QdREXV634HdiwCsVGtDc2OWJvK0Z1BqY14sMNapy3
	 7Dn4ozwCkimWNxLn011pdK5O2Hww4H8jsXtkw2Ryk7l+Temm3edaVjCpqpD1egRdEG
	 Omuo59ZDQEe2355016hsu7Yub3KbIn0nyu+/csaL3ehF0+OR8WkbLJ+Zkc/9olQ+Kf
	 +MXJQwpCkax0cWIwhwkUkVooF8x2+YU3CyuXQPdtErTwObn3VYgDfagH28z9PBwVuJ
	 LxT/WGJWW2BqkS7UmZtXrjtSg6s3pZ6JogDv78b91zFzo83he8Hz0FkMlTCs8IHQnd
	 6PKMaibidzAQw==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: mpfs-mssio follow ups
Date: Tue, 15 Dec 2026 16:33:15 +0000
Message-ID: <20261215163318.2861664-4-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=884; i=conor.dooley@microchip.com; h=from:subject; bh=81xRCsBmoQhEjfIMvXu0DaQ98rGLmTBIjvPwFgfaUPE=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2ecaTf6u+RnF1Vn75WPsm6vsd5VMD6x28Un6LL/5s qZmcuTpjlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAEwkp4jhf3iqY/eUTYEcnfOs 79uoLg7W95+95cX8d8eLWR+opTju92b471PgdZNtQ/I9Ra7LQU+07sprRDZFp9noHSg91HtF+cA VNgA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

Some stuff pointed out by Sashiko on my recent fixes wasn't worth
dealing with (IMO) but these two are.

Cheers,
Conor.

v2:
- Fix the sashiko complaint about not checking for failures when
  applying a config to a group

CC: Jamie.Gibbons@microchip.com
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>
CC: Daire McNamara <daire.mcnamara@microchip.com>
CC: Linus Walleij <linusw@kernel.org>
CC: linux-riscv@lists.infradead.org
CC: linux-gpio@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Conor Dooley (2):
  pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
  pinctrl: mpfs-mssio: move config lockdown check to the correct
    function

 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

-- 
2.53.0

