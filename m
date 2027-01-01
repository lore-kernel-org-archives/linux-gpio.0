Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790315;
	b=HkbwJsNrnFLvjI8AKb4vrAh3gvqwvj9Qpk0MoUON4Ky2y886sAZ4+wwJXsQxrMr+U5uO
	 ZsNDlye9zSIdKIiu2c2WovCXEZmc96Rz6rTfVcD2iFH4Fbmey3VbdwKhDSyrcSx8VarUB
	 aDYSw/wMWDnZ9NoIwyFtO6bb1KPSd8ZI5V/54tfdO85jYC2naNJjOEps68K6okPJ8behC
	 rqT/ArrR3MPpx9w4z8hvGYnjwSXzwOWZX5EHOzIL0O663UzpifiNNHrPPGvRSGVa38rmK
	 bIibxVP3E2UfDshGuEkYduFO0HVgUoN5Jw8MjHCZh8ewgnJAKaZ6cjlzgN2ekfemA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B6BkngVx39xOHaqdXC4YPXK/kGrapDGQSKv+52RUzuw=;
	b=FBbJh3OQcxo3Wmq9QNVFp63+N8YE/4YNMknskr3SL/tJk1t7Qu160cDNVmgykaFchd6o
	 FrNiSKQLxFyIi+ONUrEg0WE6hnZ41ou/9c56L8n+LxXui23TKCjmvLEOlf+oSRGL6HztN
	 G9dxJiDlTa1dFq9kIJ2nUeKGT0gYldUI8NbedTeKu5Y7CqiCnYoin7pUovrjD/AHesfRW
	 VW4x60oO0pEHzKh3chPPTgX2DhWiDHMEbr3J/2bMV1GRc0Lxuwhhwne029eQXIw5no1wo
	 +y4LgKCgS66h7xjWmdikbGbEFV6Lufd8BXj4cTOPFKEFIP9j1FHbsDtlcu94hQ2miGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CJ20S/ur";
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFAF606A31F
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 07:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ20S/ur
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c31049793dso60330111fa.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 23:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790313; x=1799395113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6BkngVx39xOHaqdXC4YPXK/kGrapDGQSKv+52RUzuw=;
        b=CJ20S/ur15l0x+N8LTdBTBNYnAihm2y6UbA7zzTqLiz1rCQUu5mGer0pQlBYAdm9KI
         5gbJyH2Anm6mppxwGo9r1nT1DRZtZo9FJZQBPLCX3u4/iGssYau5PStouwWufiMkVA+D
         md4loUvaJ3v9OOzS6B/MvVRlXF/X5pSLydRWS7PMlmHjC1xVX53K2rOx0Oh9PgYMoCkP
         OKh86cPfKQyi6hJtxx3fhnfWT1K8r3/swkOJk/XvWykOhiTe8t6ygEi3DnIpomm4gg03
         JfUpgMg+AqsbaiTzrViNzqbQr3tD2Jzj1WFtvBTxOEs62VfWn16YlW/HgInlEI03qqmV
         wwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790313; x=1799395113;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B6BkngVx39xOHaqdXC4YPXK/kGrapDGQSKv+52RUzuw=;
        b=M3X9LIj8hTxjJaQaLlf15/Tq2BE4QV0mFOiGMzfX4ee/FGlrd2AQwX4UucByG/q5Ps
         NEg3o4KZtFO11BZ91f7ex8XA7aIDwyr+JiDWn/eB7N7BcHgihCnjV6/x/FHTmDdLMg/f
         YLVDAf36NijzKxZctGcuJ1R1PTza8M4qT1DKbIHvRC8OgSVBR0OE7xz4/1awuISsSMwd
         TBxbfwj8JgazdeBIj4BhTYMwNWPuC1tVieAxGCJTZi/rM2XAIjtrwJFIhvc7mkEWomrZ
         YRZj5xjqq28NnqdlF/gau2NTFLnvqso7UJ0SkgmDIvhc2tZMcv7lRz3f4ig4HGFt60HZ
         tbhg==
X-Gm-Message-State: AB4q+uHODgJgdttGdY7ctWB4PTQKB9J1WkOVqbIcdW8J7/K5un5zR8oV
	d8lLFXoRYs5IFAtSWUJd/rb4kP/lPL6xunVwZ5qPXoembQwhDnJyNQNfAIVjakiDPSEvuw==
X-Gm-Gg: AZFdTZd8jRvnKKwQvpIUEtMEnSgJzhgjfotLjsBPHVIN7bed4dPOC7VK4aIQPLizCxF
	FOkrslUrEl2kwCsn1Ncn2CeE/aYn3XGZ7udSnAn77ies/sclgGd5pz/r2NCRslte16QmG3evjhR
	xkGkgawVvdvs/XlIF7HTcvaUXVbFeIg3ANLXngKdnckpwhRKeC/Kw11YsFqk2uF91u0qchleTrm
	pgUGIaPt5X20Tch68vx4j6owp9IFzkgHUlN80OYxeWQ6NXQ3w493FBb2ZZFHFhGSWvn6QRxI3P5
	wyDtlGBWSKzSmrPB+6k/RWQI7tZIj9VljZ3HnWxOtqFYupiCjfOwdeEXw+e04sDdf++hLU+Ilj3
	iGbjZmTqzyYKFWWDsIzUSfy4Z7t5WTJHYHFeHScy9xk++2+b9RasEy7qQR09IbPxT7+YassNZNR
	uionxPSOEuPGcZmPNuZTIF3nfOpaJnJiCRTGV/y1ds/1ooKCfcpSNeNZHNDHjDDrNU4JDdLqrL4
	snyJzMZT+oc0OYQQkCePFPbhp+Nq8lEQLtYToObVaSNPVeub4/WLxzyZjMnRscPPWuY5TQG1ZAZ
	RulpX+JlPOp6Y/ZrwawHs7qoW6wHzkIoKv8DMNLqUv/miv0FP50=
X-Received: by 2002:a05:6512:15a0:b0:5c5:84d1:4b51 with SMTP id 2adb3069b0e04-5c5a3d006edmr6604949e87.28.1798790313030;
        Thu, 31 Dec 2026 23:58:33 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: rk805: Propagate pin mux register errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.240-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RK805-family mux helper logs a failed register write but returns
zero. RK806 and RK816 have function-select bits, so their pinctrl and
GPIO callers can report success despite an unconfirmed mux write.
The RK3576 EVB2 selects RK806 DVS pin functions in its default
pinctrl state.

Return the regmap error to those callers.

AI helped review and draft the changes. QEMU/KUnit injected a
register-write error into the mux helper.

Fixes: 924764aa5f2e ("pinctrl: rk805: Add rk806 pinctrl support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and RK3576 EVB2 DTB; QEMU/KUnit synthetic
regmap error. No RK806 board test.

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index b704781c9a32..b13f41af10ad 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -469,7 +469,7 @@ static int _rk805_pinctrl_set_mux(struct pinctrl_dev *pctldev,
 	if (ret)
 		dev_err(pci->dev, "set gpio%d func%d failed\n", offset, mux);
 
-	return 0;
+	return ret;
 }
 
 static int rk805_pinctrl_set_mux(struct pinctrl_dev *pctldev,

