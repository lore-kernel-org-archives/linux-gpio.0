Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289406;
	b=oDXVcMNqxIDyfJZ0nSeG472bSNMWbGLgDuENjCIrdGD6XoxhAH2J6oHKJQwm7XAX0qo3
	 +lPJuK1nwNELCYzUtbCHAqeIA7GttKyQr92lzxZRWlmkl1O6fVEnmeYb8ZteMXguXoTE9
	 b0fYu0agReX/QyQ1GyxVsrUuKa5csmmyblxZK+YEMLkUV1R6W5r+zd0IKv/Dwpw4+vG4s
	 oEMGVAPFJfGmRwqfCyVtvRx1Kyo78ctmr6kS5d87ND8bkABeQjXuQ/wVSqqUwrtF9T7M+
	 Esf4AX7ASP12kjMJKu9szwGgFTOsaj2X33xOdYlLIBVQEoXiU2UreVxYxjgSovqEryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=;
	b=S1vBqQwyCi4/pyJMma9TgQc2kMNO1Cs/E46HzdvTLhj2Z3QzAL0pcFHsiV2x05D53kKO
	 frBu5SlI/1CNoi9A/SWnVY5pl97G0ouWALyB+WD+sJHW/vMpGjqaygiqY7jMHF01q81Eo
	 hrrVLnaTHwoDKQ8PX/a4IQZkwPgHtDOpkNf52pQaY/hFlGYftM5JXoxOkCsRgDbRipr0L
	 kjAkfZxUOCE6xYSgOszLeSmqALE3vpqAdw9JjccSEDcU6GC4oVGGfu5NkMmz0U3xL5n7D
	 XT+PJTzf23zJhP2gFsWubyTghMjm4Stz87GbNq0Lk68QURhjUXU7F5a7txmGomSz+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s08/+04Q";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E003F606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 23:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E003F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s08/+04Q
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfe501002eso78218b3a.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289405; x=1797894205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=;
        b=s08/+04QM3kySYjAu0YPJqKsetb4kmx4ZlrdOkwWx7nsryz8lzIR3CmXv7aP/9EWsj
         +a/n+xO+N3kdFCK10dFkXU6WwAICOKGutZ7Ozp9+8CAi1I8lIhdnOQtYImjPowhzDs42
         I+S6K5ElHtOczri5koBrQkfsI9g67wSsQDkcG4r3YCESzdzUbET9+dojF1oj93AqyLBy
         i00A9ggmoM23Oj/7Uc3d3JYcaD6EtSYYayvrbdcHXFQZcEmqaY13GChKfxhhobthKlon
         LymXn8sZLAhhV2S8njJjLXFsAkqsvy3dxKsYngRk+yeu2d/lEAbB0xHr58aK3bl1cfaM
         VqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289405; x=1797894205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=;
        b=Wb8uDaUgiiVo78JlNrcaa2ZdrnYt6X7CTpERmA1QmDCZzPKXXyugpaRFODD2psphew
         iS+diHxazTAMZSPe5hZJ50Qf1RlbCWiEJz66x09smQYfU5zDOTcg7nvPahYSmcrCZSm9
         6kgVOzGmn/m2xSxHVF08p5I7VNMEYZbSRHP/vH5BufrYMR3BjJRaIYAxPHHyzwuK6SNr
         V5DKh254vz+CcxT39JSaqReeYSqH7EbMvwmUOmMRTVsBa88AuFEEGqRXqHT5bi6LyxO0
         YNFTaINsgUOEQiaoqOyIFe9zREBVzUIdj/sbpR0sVwxcTYMN4U9cRzRWRvBeLu50AtLy
         sJBw==
X-Forwarded-Encrypted: i=1; AL+hErGb0Dq86pwxWqpeXE6f/xL4BdG4Dx00nxkiqd/PI3SSpP5BIoHT3I413p6ERNGJkfSHmcwlK50+6/A6@vger.kernel.org
X-Gm-Message-State: AB4q+uENcGOPta/QOFfS0YaiehANNEm7mPYW7WzUUlWOLRpZwPH5Gw9M
	MLaonWYV9XGkLmJ3xp2Lic6xMmwy1A4AHjtV3/lerlwCIHks1NniNyxU
X-Gm-Gg: AZFdTZdcoo6LE71RyWndf3xzfdC/Mi29qbxKdrY9vANSoW0L9PTVJQUO1ZSzO+teK00
	NPycO6gCbVBHf+YTCMtHtTRZ/Gde7RIGCn1Jlqj1iokXjlg+cwS2HfADD6WdX/fgj7dXqr8N3x8
	TxIYgxP4Cs7YH/SkNOt5DCGplH542SGAba0VzwfvbjgD3z2RS+gwKcd0/bwOu+4sA4UGVNIakbR
	AXorbJQHvILC3IyjdQx3jvc8oQnwnle08kQ86srTrcrDLwQs6x3SykTSqkGy9INLBE2zzSDDU9U
	T8kVY/0bsAi+LE84J0MgkDZrFN3LvTUDWgVsbXloPnT8aE9O5fJ9tQVQhhUwKRM2C0wi2Hx8sXH
	whk4C8e57hIbHVS7mcpP4PCOm82yUKZDDL3zG61Cy3pMyjwCXy8jYPbVQIE9iCu9nQ+ixVsjgUp
	Sfx/XsE97PyJDDnj6XHh2hw1sBn3aXGTjqrMtd0Q/NWJidQU0JoQMcNIv9EsjLEZoSFSgakuc0c
	qmQ5dDc+XnEW6qwO8/QycRdSOot2UMB1SCRxHCzMt11D0kOkVHSXqZhHYTesDiKBglCIvA07/9K
	YNQBt9O8Ds/9H9ZLTEYIj39o4TUn7LuQF41dq+L5hqbMlF3s1jUz7rVqeLro3vf6SdlsySnB4qB
	t5RK+lTbNJngGTfHzTPuHGFYXcjcd1d2l4f9u6oQ9y7Oi6+cCJoiwJLyhHDD2X1hHjEODdBLKGM
	p046KK7VLV4kDepCUIAFj7/+Ah9dpje9Akr0EGk0CYsbsLl5vjihJUQn2bLno=
X-Received: by 2002:a17:90b:2750:b0:3b5:728d:2d27 with SMTP id 98e67ed59e1d1-3b931328222mr415799a91.38.1797289405180;
        Mon, 14 Dec 2026 15:03:25 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:24 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] pinctrl: armada-xp: fix the soc info lookup in suspend/resume
Date: Mon, 14 Dec 2026 15:03:20 -0800
Message-ID: <20261214230321.327865-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230321.327865-1-rosenp@gmail.com>
References: <20261214230321.327865-1-rosenp@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

armada_xp_pinctrl_suspend() and armada_xp_pinctrl_resume() take the soc
info from the driver data, but the driver data is the struct
mvebu_pinctrl that mvebu_pinctrl_probe() sets.  The soc info is the
platform data that armada_xp_pinctrl_probe() attaches before calling
mvebu_pinctrl_simple_mmio_probe().

On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
2G/2G split that pointer is negative as an int, nregs is negative, and
the loops never run: the MPP registers are neither saved nor restored.
With a 1G/3G split, nmodes is positive and the loops dereference the
first bytes of the device name as an MMIO address.

Use dev_get_platdata() instead.

Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armada XP pinctrl driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index 8bf51bee221b..ee2d8c54ed89 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -539,8 +539,7 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 				     pm_message_t state)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -553,8 +552,7 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 
 static int armada_xp_pinctrl_resume(struct platform_device *pdev)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
-- 
2.56.1

