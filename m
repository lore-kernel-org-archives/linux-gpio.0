Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442644;
	b=TP7V+agDBMQB/N7tJ1i4/PP1ECxeY74jWkcqJeo3GDIOB3wI1bhhsDsnN8OBYcQupCqo
	 yREkmZHFo5Fh5zzyedw6+i/1kwgdf37+KQJjnvI19Op2JIRTZQSJtr8nFavBVyZx+hA32
	 qoFTJfRulnNmp/Zou+hhTHB8RqIxtqnqh/Q2vbUQeFvxhWcYkxNoTvFZzaEPW75Cf6haF
	 on92BgZwmgZGMQWfRrmdx0TjD04yNo88eT3FbaVzwuX0ZsQghr1SD2yCGIs+nLWXD0aKZ
	 vE58Nbkrrcz14boxz2HvWDFlkDtgCZ0BjUAoOdXDhKxmbNMpWUVcViGHRBEM1oMRWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
	b=BIANSpS+guSPv1LUaZ+ftH9aFYZZRRAdH75D61eEkUEPdIx7eJ2f3HQGq5DEmkB0whQo
	 n5musnAz6W9wKE9SZvZ5nUrlDslUGUBfO1zOgztXSWyOmhIaq/A3HSyze4OUgSVJvvENS
	 agsWYOlwsmM5nFzD/MzYi+Z9rrJKhK5y3ME3r+Q9nkD/mBpSMzt8gzI+lasQyxsGy0+Cg
	 +E2FLVpq32qkbZbeqk/RqYu5oawPv2MXQCNnrozbnQ1ln8G9xpT54RVcCjdAWyk/Y/mvp
	 yFyE3Q9vHj7VDOLQ/Y5SKJSPk+SXKZNCPd76fP2CFtj4XEPR75qF00T7O6otZxE+6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11346606A321
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11346606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so5233445c88.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=l33U7WSIewEeZ/fRYDwQiphuZIugCVncT5PrcPXLbBlOoabLbfrSxMuevsOxVWqTZY
         uTx/xlWqzGZAKvbXgKrArEwYOAlW+/eiKlfnFjt83tKLmrfnSUmm5017U6Mf9l3OMyqU
         FQ/3TMQ6M/c4YxVELSLNtcEmmAlRjJbt8boFlMc3pp/QU22UGRGAaljdZp+U28a4ySnF
         o5fS0JVI+yw8YfaEi5Oe+6dU5Ws8amn7d/Reaj5cBF8B4NJVyfSB5NDaaGE1HH4Gvj/z
         EMNzlB5k1Yz9BNLCJSmyhkLOTtY74buAgTcKF79TL4R6x80fgC00MJ34sDEtKE6TP70q
         oezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=Nc72qs5rIufyj3run9ziaPzoGDSXa816srzway5z0AIHcf4BSEPlpMESNOep3hpTZt
         s3Jzsh1orb3jj+0bvNFWroowhvGw6iBxtZqqflz+D3cL9P8kmPaljBN11ug9DPE1CWAu
         Bjeutvl3K4YhjvM8pU+z2CuL9izqBd6nL/b8zVhsqlEBfIHnaitUGVm3xpdr4woje2uF
         J/v7MKxHC6/R4HcOlFJ3+kv8kChrbipnZcQcEiKlRoGMQLlxixzZAxOIwx+KShBGzAGZ
         R0zzfBv8G7cGLLSLWXUJb3bgdC2S2Boqflsx6ize6RfeEvX/c2hAMkbvqe0YmdxzlZNr
         d+Qg==
X-Gm-Message-State: AB4q+uHdImXt29zQG8ltHw7tGMmY7HYoWOp3LaX/7WFt6gwUv8QR5AEZ
	YVTcUyYUGRPyIfnuF6MrlN0MYNqtwsj7fbgk+DWp5xwzDjORV33Df1tP
X-Gm-Gg: AZFdTZcSyy5yrHphv2tnl9Vej9+m6/MNBWzC/QTQ5p/1Q8vkzmsmJBdH5zpsmvNoBFa
	u9LZntKZ4AYAr6Bp9mDfuCW/Qd5inu9UU5mQvfJ+2FoJZuxzTtKWIq9kwWFPmROtaQAm08YeJ0n
	dvkFPPh1Xtwr2byt1MPZAr1K8prePzhbYHU+Cnl4f2L3YQQorecPpeUvNMPs4a84RmLR9uRvK/O
	efPmQBwcj1EpLGsH837EAz7MBvVbV2UrtiYrAiGlrVz9/+AWSaR7Na4qrXovZJixwRqMSE0o6HH
	fsr8KVbNKkWQa7xoFXymXp+MvnGsXirNNKylskqOyx9y9cvqPGYJzMhIeryDpm7EPmA6UTm1M89
	zi7cF5B1F6dV1gl+f14oRgPtbG/71sg8p3IDq83qHG8CpM3Ir4oV27+EgtMBbPgj6DlxLUPdceg
	vOnAYlZqNSpvRE9LWBL5hTEwbZGT9REXPaPhjE4f35ao7VReGzGG7UX6lHoG8xuFBabZEWu3R0P
	nzdSFKoqLqi5hE737mtELK+KAhhF1Q33i8Vk6JiACQs+jy8DzJb7ADcLiXFRDmSyTNlF7LsLX+n
	XgVqjjp5mNPHk4/QDj3pmsZlYvceZGnP52jwVLhTAx0boVoPilM5oCFdP5M8irbWaxNEu+maFt/
	Pe7ZSOmwSgGpPErlhv6bBkfInAV0WIg==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

