Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350770;
	b=fDx2rnI3Qp9SdaZHkJoQjg0RPcbsMoxyNmZDAR36qoOJEs/8JGI+jj9WhAHTHwHFFM+O
	 NjOwCQEdKx7wA/9yABe4oLtXmu8euodNjGiwEVkNKKQyeCej68EUi72RR2d7IwYcUD3GS
	 QgFqZLtcp5R1O9dAAU47nFoT0TAWEa8fhJIu7r/6GM7jy8NscX2DVvCBaRgiXugi53npz
	 2stlaaSSQNoecIMKN5fblnntNl303fgySbvGxW+9+WZK+yWP6j1UHP1i0ymJBJElilDSa
	 gs8J7L0IoT3BlIqE2gvEOlWveGBPTwMrjF1zRSGriIwj+SLAaTYxk62XU180NeyelNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=3plsY1uzHyILL3csQNI9S5x77y1Vx2jhrFoRc+xmHek=;
	b=ufjx9sM7Ln0i1+o6NNDy76tvI/O8CeLyWJYnPtIIQc6zQWPs9ZFdoBI4JktMp320lFMr
	 duKvpFT84/qzxnysO1R7yjmr27gCwQMufzIPyeI5jXHjwYc+MQp3kIYD+/uhdXyXhcZ6T
	 ILRBTlIKawlDPGE43urTo32OLS60bDrEdXcx82clUs6D+gtBw67AFvOBGN58XN1aFAQ36
	 8wFdXz7gTEr4M83UJx4XQi5AKv+bVDVU/5WQSvm/txRhCbHIeU/HHkpycCzhkRl24PlOs
	 7LvyNUsMxtXDQ1aipX3rkk0lRjuo6p2XuLx8nQMpLY4BHAVSW0m7zNtq3EtZfYVCFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRQ+RdAS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D9F606A331;
	Tue, 15 Dec 2026 16:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRQ+RdAS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E731F00936;
	Tue, 15 Dec 2026 16:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350769;
	bh=3plsY1uzHyILL3csQNI9S5x77y1Vx2jhrFoRc+xmHek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kRQ+RdASJfy2ZrUptBjsJOjOUgCh3EdfobnzN7KIREiLFVkyHBCUNbyt14PMYtt6l
	 +MKKk+nImiy1341h028Dl3Csg7tZ+fjWwgTtLkiBsBAisfh2R3cb49J2qBlaihmz9Q
	 TE0Z0MQE71x6hqMiHYiK5BbfDHcq/uzjcwvNy+woMrXhk5tASdRM54ab+wf9YGsrwZ
	 38iAIUmsMbAp31LEPbmMktKFcIOf8JcumhbJTqCMfsDaLDQgIYbksr60th2fOdQ1rp
	 eU+lJJdaFtHCT+l2AXw3zXqvE5w3ZiZ8Vx9BWUGsVF8MOBkNhYNgtXZMlYfJIrOi29
	 zDdFSJ9w0OIcA==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH v1 2/2] pinctrl: mpfs-mssio: move config lockdown check to the correct function
Date: Tue, 15 Dec 2026 16:05:05 +0000
Message-ID: <20261215160505.2816313-7-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160505.2816313-5-conor@kernel.org>
References: <20261215160505.2816313-5-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=conor.dooley@microchip.com; h=from:subject; bh=3ybAG1qJr81lE8zQfVyvQJ9E21w0rmHHeQ1dl55o5tk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqTH5vdKGSYV9T+fHiSqI/8/qrE94+3hhRs7itAM+Z VfLchM6SlkYxLgYZMUUWRJv97VIrf/jssO55y3MHFYmkCEMXJwCMBHzCQx/hfeLq/Oc+f3/7M40 FQnj+R8jyn8o1Zaonq9KDfrAP3v6ZUaG+S2/vCOeCGp9CrT0dWX5Gc+le/ybbBLP6g6fwrjrP0+ yAwA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

Sashiko pointed out that checking lockdown was only being done for
single pin configs and not for group configs. Move the check to
mpfs_pinctrl_pin_set_config() to match where lockdown is checked for
muxing.
Pins in a group must be in the same bank, and lockdown support is per-bank,
so if the device goes into lockdown the whole bank will unmodifiable,
therefore checking at this point can't cause partial application etc.

Reported-by: sashiko-bot@kernel.org
Fixes: ae8294d0d1e9 ("pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 52bc4fe003c1..f67cc318582a 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -559,6 +559,11 @@ static int mpfs_pinctrl_pin_set_config(struct mpfs_pinctrl *pctrl, unsigned int
 	int reg = mpfs_pinctrl_pin_to_iocfg_reg(pin);
 	int offset = mpfs_pinctrl_pin_to_iocfg_offset(pin);
 	u32 val, mask;
+	int ret;
+
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
 
 	mask = MPFS_PINCTRL_IOCFG_MASK << offset;
 	val = config << offset;
@@ -575,10 +580,6 @@ static int mpfs_pinctrl_pinconf_set(struct pinctrl_dev *pctrl_dev, unsigned int
 	u32 val, bank_voltage = 0;
 	int ret;
 
-	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
-	if (ret)
-		return ret;
-
 	ret = mpfs_pinctrl_pinconf_generate_config(pctrl, pin, configs, num_configs, &val,
 						   &bank_voltage);
 	if (ret)
-- 
2.53.0

