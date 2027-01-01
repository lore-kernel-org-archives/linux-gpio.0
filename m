Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816213;
	b=cYGXZu3+FyDU3G4bZiGcsY4dl19x/GG/d5u3RvyMuld/LkUzfESlVXHxYpqmOtboypKZ
	 /oKuxDOR41lsq1YTL7oAz/4dzUuVNRFubmK1vJOmQSDGO9rXSHN+3dpyqPOjFsfOGlqn0
	 Lj2K+TrkJ2z0mqzwgSddRnJwxuIb+Qu3EYszuuxCKIuAnTkAcnHJ8cDVN+Qa1JcKErpu3
	 94FqIXEFdhOwpheJuuCEfzYWLHwYKJBmhb+FGObx0InfDxH7lsxXg9vRuH+ZQK5k2ZxNl
	 90/Pk22+Qx8morTSo3ICz1eXQkye6rsN/4nsDZztTlylkuS31TzGxUwFlrZolgxQbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
	b=4PRIUzZ8pj87eoD5QaK80gy1mpv8KZRf31nuiEziEdvCI02i5TZ5YLtpmcmJbgekCcEa
	 Ko+8vyWXXv2SxqY+TTTw18lLyR1hZMTZLvIIU9Xf4KcwuZyIYZu3sEG2dsi0rl/X4bOQo
	 +NdsVUr2DITgOujnCed1PO685vZ6sL++LsgkLBON8DXgQwEAGg2fbIS+MgcYavtBrtsAR
	 r8R9vcrg4YkKUfE/Xs3xpjSkmpM1qonpRycm2YHCtF7g17hd8Kt1WM/gosfZSEunuKEHx
	 H2nQNA4kRPaETr88jz/jyPUzzj6pfZOidOqcbZVgHT2RquuJeAfcPJpmZ8ZahHup8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM2uQjXO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47290606A683
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 15:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47290606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM2uQjXO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5143449f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 01 Jan 2027 07:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816210; x=1799421010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
        b=EM2uQjXO/qZjNjQl3BJzYpk8XyyjDPFLK7KZYqnAsQu3iK9q1ox7dwUGgOasd4KMSn
         +ZrZxZspZbqcktwtb2i45D6lfVoEBSTguvVSXvpiVoDJh5ykb79JvWMSK9W7JVR3PKrC
         2NYxrp6FdXSc66pFmNroezldEv1SvRm9R9YQ6P7rg+9q/XdU6C2zsumfyloifWxu2P2W
         zqgK7+TSUO6e4UKIAKGDxYLO+ejzLKTdYBtl7JBFOVV7gna60F//HWiS3REQPk9XMpd9
         ScKN2Ou/faCayys2fTdNirrqSlSq2yMNWzjTG9jJNEu7Y68uBdahEUNQvr+L32+zN1fJ
         BpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816210; x=1799421010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5qNqjttJH4h5CkrpxxNSCLF33mOXof3mZheRiibVKo=;
        b=L2V1FrkypCmnMEqYumu+vaCObwTsce4Ku3whS6i8UuZ2zk84eM5YQFn6RM/2xEdwFx
         otWJdCQW2lG/TkEI1520jSGaUTTF14dO7E2UEqkxq/5UihxGNSQM6f+rKLHbVjbEEIdk
         TJ+7bh+XG/Ugy2AsmjFjswbXDweAWQxVClM4I6Su4a653gyJ5JeFQbwc+r0re9bxQbp0
         6dHCP7jEl+G13h2rUFyTMAdPEJOZvZY3INIYNcsAQF47lv+y3CMn0TTe2SAuQH0wizG0
         teyt+WbbMjVShvBck+fE4x3pR786JV+fLH05w+dfcytB1RxsEt3kY9VDLsc+LHj6xt9t
         uEiA==
X-Forwarded-Encrypted: i=1; AL+hErGhzbGncZh/BYSSXkgBmwlzl8fGkHHnI6bXcX0ZGMEi4sOtl1CfNsNra/D/LFVUJQFfuH8C2tgi4SOP@vger.kernel.org
X-Gm-Message-State: AB4q+uEjMcmVB+R3GNK4rfjA/V25oge3Szi7O7JRoCbI6gHGlgOhOAdp
	35Gp3JhKpBsEfR7IcaCnm2amBoUCBj2cG2V9MeZv75UN5v2AzxHMFJYB
X-Gm-Gg: AZFdTZfxOXdUOlAJ9Z9FYmlYjNZTKWc+DpHLUucV+HHr93tttXKoEemtfRPcbXxgc/k
	14q7MBvMimbJLnDWWqF+iD9oSry8BfcNDgUgxgeL5KMqnyqlBn6oSqPTRd/OIwPiujepAaALF3j
	xsYkqkJ7wSRWHEDbNR4/Z1SCFF//AZtk5PuXXbBBwuAUrGPPAAlzgTrm0eyeeupwazBeihVQ8CG
	iCoc7J1BV4poJMeG7dHU7o1M2oI9b1Jc+LlCQi1bwonZQXG+NOzccrUbRwL/F/m2wib2ZiYnQlS
	s2CG0T+J2pFVDIhOhexvFGlwrE99FwrW2N3VBc6toL6KS9oXw/Yqfkwt5aO5poQ4RLj1F3kRYkk
	M2aQ3FnkBcSg/bx7PKafN8W88BV1GApAD3VN+BnZEaYYU2WPOdb2yLYdFz8y2EEOYudyivaRyPq
	TC+smhaoh3XXfGmQOaBD2MQiJn0LQn0zRQ94wgpvl6OH93ZIlKxm3LAZvt4qH1rlUvE4KjAVD+v
	y2tY/5kosBIWTh5g3Fe/t/yFP+qg6Pvupncx2+E6YuVIBciBOVJQLoSNdtUW5l6sjvfP3wAq9LG
	ezGOKdhOL1iOpuNVpSmN94Hh/PsognYuVqJaeBxs2Myd4jc8cs9RmXgrxmeILyFEmapQVkTmhR8
	IUyKbXzYLC1GIJnGx
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id 5b1f17b1804b1-4bdcf8cc7famr537934435e9.18.1798816210540;
        Fri, 01 Jan 2027 07:10:10 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm737438505e9.2.2027.01.01.07.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:09 -0800 (PST)
From: Constantino Saviani <brainlessvibecoding@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Wenhua Lin <Wenhua.Lin@unisoc.com>,
	linux-gpio@vger.kernel.org,
	Constantino Saviani <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] gpio: pmic-eic-sprd: fix interrupts of EICs 8 to 15
Date: Fri,  1 Jan 2027 16:10:07 +0100
Message-ID: <20270101151007.1029421-1-brainlessvibecoding@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The cached IEV, IE and TRIG values hold one bit per EIC, but the cache
is a u8 and the controller has 16 EICs. The bits of EICs 8 to 15 are
lost, and their interrupts are never enabled. On the SP9860G board these
are the volume-up key and the battery detection.

Make the cache a u16.

Fixes: 0f57b21300c8 ("gpio: pmic-eic-sprd: Configure the bit corresponding to the EIC through offset")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino Saviani <brainlessvibecoding@gmail.com>
---
Tested in QEMU with the keys of the SP9860G and emulated PMIC registers,
and on a Nokia C01 Plus (SC2721, 7.2.9, out-of-tree 32-bit port): the
volume-up key on EIC 10 works only with the patch. Not tested on an
SC2731.

Found, fixed and described with an AI coding assistant.

v2: Use my full name, no code changes.
v1: https://lore.kernel.org/linux-gpio/20270101143316.970881-1-brainlessvibecoding@gmail.com/

 drivers/gpio/gpio-pmic-eic-sprd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pmic-eic-sprd.c b/drivers/gpio/gpio-pmic-eic-sprd.c
index e8b9ce5cd231..d577921c3091 100644
--- a/drivers/gpio/gpio-pmic-eic-sprd.c
+++ b/drivers/gpio/gpio-pmic-eic-sprd.c
@@ -57,7 +57,7 @@ struct sprd_pmic_eic {
 	struct gpio_chip chip;
 	struct regmap *map;
 	u32 offset;
-	u8 reg[CACHE_NR_REGS];
+	u16 reg[CACHE_NR_REGS];
 	struct mutex buslock;
 	int irq;
 };

base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
