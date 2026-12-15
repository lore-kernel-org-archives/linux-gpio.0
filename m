Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352410;
	b=0HAM61DNNq2tQeU30Q3gF+3+oerhKnWMKswcxzkx9AQfhi1jsgBwwitXDNfnP/JVgsDD
	 vxvdSH8IsdXdbRJ7fDcfquSwM0pd6V7z/g7/BBibMZqoJT9rjWNMc6WVsp43Fu5YO+HBO
	 CmKRmkaxJxx3B3Zfq//RRgyKFCgUpykU8Ti7xAxeE2qgQ9MF90etWk0dXeyz8Tp3zZC8C
	 HLIsqQDaVhzfIdq0Ff8EChd5YfNS2mfkmSm+ca/xL5DbdbC4hanfGwgnuWWMiWtGPPPAD
	 1023mEa3/TVQ2PooEbGp4dmABT9BW+ypMmyTS/kw4+8e0vH/YDvFzH2uVlIKkKh4ifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=VTNACPRzA3pyzk3Ti5BiLWLPtQLPYoOl0xvjs/7QxPU=;
	b=g6GnohY2x7ug4LleJs9NUuBXzo/Qd8iI0IyKf+woZj1DVPw3Xp2DZqSpkAfSeAaTEjl3
	 DWp3I4lmxqetdm4VW6tYt6fb3KMstYiDq69CpYBP3BXEP7wnqiSlETKu8Svu8N06qvNjL
	 JE4wytA4uvWEuGfgpYbVySVAk3W3nqaqdyLu/S9hXFaKzpiUjZ+jIue1d3D4UNJDGUILP
	 UecI8H8GTAYj2lLjhOx8wq6moYQ7khoC5Mb4O33zURYwveNf8+Pr8F9gcZMQqoT8BLmYZ
	 xXVNGhAKihzOKvcg61bnoOM8oViRIaA7mdkTtYiAgBZAzaUfh+JcXj2n9lcgn8TMbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwJ46ClJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12F8606A31D;
	Tue, 15 Dec 2026 16:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwJ46ClJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02E11F01569;
	Tue, 15 Dec 2026 16:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352409;
	bh=VTNACPRzA3pyzk3Ti5BiLWLPtQLPYoOl0xvjs/7QxPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwJ46ClJzDsr+SP7Ex4dWNZ/TXLIDGxoQvzClo+99+asajwZaap58r+nSwQEounf3
	 T/ajXfEjwreD3A+a04jxY5LSEuKCGk0YROQfUCqqUSfzuy2qlT6BJgBxApI4lxjZt6
	 IN2s6wrrnVyMInTCZ2s9AWBT0XG7MCEHYgAjx+7WTRIuAoIk6wxE2T+5bavccWft9i
	 fBghJU04axjmmVUo4H3LO7+ffqacUWBvgnmPE0jSQk2Fh/j4CCLwiAUsSFy9MCgoUa
	 IM1IA4O3rwo2gJXvR27hNwD6yUVGC6rqX6URjzgpKiJ6X9BZnyWnPIkG0tq0uKi/V6
	 panBffpXd9MQw==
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
Subject: [PATCH v2 2/2] pinctrl: mpfs-mssio: move config lockdown check to the correct function
Date: Tue, 15 Dec 2026 16:33:17 +0000
Message-ID: <20261215163318.2861664-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
References: <20261215163318.2861664-4-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2401; i=conor.dooley@microchip.com; h=from:subject; bh=xvuG05qFUu67hWMZRkLUqoONw+ZWGqoH8q9TahPhPvA=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2efkE3MWrY0+7ni9M3/Sc75JS1LLjH3+ybx95b9uQ /ci9WkWHaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIz1pGhnNbQ8PT1rwoDz6y XW7vypL1N4U22oSe7F117O6MCmljVneGf1alL/lWbK57EmXe/dReQDD/ws1GZR+hcM8ti3JaAkP +8gAA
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

Since setting a config can now fail, modify setting the configs for a
group so that it reports encountered errors.

Reported-by: sashiko-bot@kernel.org
Fixes: ae8294d0d1e9 ("pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 52bc4fe003c1..bb596b6dd4d4 100644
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
@@ -618,8 +619,11 @@ static int mpfs_pinctrl_pinconf_group_set(struct pinctrl_dev *pctrl_dev, unsigne
 	if (ret)
 		return ret;
 
-	for (int i = 0; i < group->grp.npins; i++)
-		mpfs_pinctrl_pin_set_config(pctrl, group->grp.pins[i], val);
+	for (int i = 0; i < group->grp.npins; i++) {
+		ret = mpfs_pinctrl_pin_set_config(pctrl, group->grp.pins[i], val);
+		if (ret)
+			return ret;
+	}
 
 	if (bank_voltage)
 		mpfs_pinctrl_set_bank_voltage(pctrl, group->grp.pins[0], bank_voltage);
-- 
2.53.0

