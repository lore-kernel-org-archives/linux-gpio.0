Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178227;
	b=O7HGaLVEptT4o3i8nfILQGMj5YRksBK8dYndpYew0XwMZSBnh5GCAitixWUVcbmFhNF2
	 xe2ArjTrSZiE3g6bVAMH8nIXKXiy3EclTfiT0LZoCL36S6XuR5Y44CMonWyKilx+rVhs7
	 9n5t3JGL3qpweJnkELcou6fvAptCWibkYoM3u4D9oiodNoIKJId/Py7IuQNTblaiI9HZg
	 NHors5TZ5lwGteTozstpTNvh+gN94SAB/RuDq+36CK83W/fEMSd9CjUw/qYekQDVIvpcS
	 EhLppOPmYlJRYSJZHdFgi37XEuZUPO7tPU3NQ5NvhiwEqyqAkcUAKYl+eXFQq4QZfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
	b=4S5wNpI+sVvmxZt5MGHBPtZCSDYKrG5gdP5C/XK9rWRCWrIiCf/xboyEr34ucfkASfYj
	 NWzPDkT6njF0Kv0Jr2YPYrmSzC8n+Mau9lNUVI33pKGLLrY+/Z3gYmq3KcsKqqzs/IxSR
	 c9qVBwLJvXeqqAApFhTcUlVjW2pPj3v76YYo5VG7CoAOep5K2UzJmTtYKBG4VSZo/D+TS
	 TzvM/oBb6XPRcvWPbhkrZ1cr4HzN2zOwcD4PLnzPBWYyx4Q106bvP0B+4ElSlY4gQIYAd
	 fLleIldnU9cVCdmQtzD6hRPQBaoErwWYaluigcgGGQpcGl1ue95Yiz8vSQH5C3SaUpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=floating-gate.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819B0606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 05:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=floating-gate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1983610a12.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:57:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178227; x=1798783027;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
        b=EMpNWTILoCLGBvU0FQEwrWmFiB7ATZVL0mweX89IwUytpRgwvV9NA0H6RZMlRBH8H/
         kea1RcAZ4gfsZwGpM4BB5R1Tg3BL7JFZBubHH+SP8jd2qOtCkv25kAdVKqx6Vz9wQfkU
         zmAGN0ClX6YGa0MoeIy0wp/yd/x4q3qkezYmAV0Zq7ip+MWKvu/z3F+NCuX3K2HcqtQB
         cs2hOAgpoGXXNEARkQuGcRToH6SLdPl7JsA6ClZW2WC13UMAbc55aGyEl5ResOUOIwyr
         l6NWlaiNhSej9ageF/rufmzurzz1b3aAiJD8bkhwn+84OHVtPR/XUMZwkQWpysLNg0QH
         t47g==
X-Forwarded-Encrypted: i=1; AL+hErGGf/jjCu6GAmUHXMqKfIT9EgVct5xhGKTvxrYATxqY2LBRib1Hltm1bmQdUYApo95XvKRarhAxamHV@vger.kernel.org
X-Gm-Message-State: AB4q+uHNW6iRrnpMo4/WKvLAYXlGFf5PVruy5jKEA3WvU37nO4V7aTtJ
	AIhH/TEWr+0Q4mr4EJW4+M4G8YdJWUzwZqhn3mdHffeRjAIu+rZUJScKKEFwOJWk
X-Gm-Gg: AZFdTZfq3sstwMcqD5Yg2nmYb9pfx1tt8sPHM/T9xU5F9EjwsZKKE6poijbv+nuynuw
	pyUmzxqRdeaoffm2rmEMbP7FEjfr6Iy5mfuEfivHphg1oNZTTuh13kPG8MKTC0HeNEGf5N5t7JQ
	HDBC75SKejJnw5KM7NPWiJzN3f0HennWCpr0TBVMJuNZNn0kLbS/n9grrAnD+ssA/Kt1vuzmL6V
	gVJ7I0K0QOJ8SevC35Ozb9hpZzhkb/go9TAtPo5TZnMyxMJKODfiA/ZYZDJIHbpZyjdHCgvqh2h
	OCO8/XIFfiIK8m884Wb79iLmRmP7TYr5UhTeTMe4rAz4VcgblGt2gMvT1bkHwb1R67uIOMu+745
	AXW+KW5gGDSNzkcJ1Ux8IMFW92mxZGniKy45X+ulVMYbyk+KSTAlSl8YQTSZ1PTkR6PyW+SXD0G
	K23jCFrLYB6oYucDLrT0c8CILMp4s0Uq7SOZgBCkfX/VS/9sopgwcEoTW9wmxeqB++4yT0tjgsO
	bBl1sKbg/k7noKWTH7Gnm9q+I7m06dpheaNwiBHpbXQXsdrsJYtPKlBq2bTrTILIBjTcw63h87J
	9qzsNJSTrltF/T62ZfUBYYUHJ8CysotQevoWFV4/x+8XB1hHbCftRWmQ34Fq5Hp4feAYC9SHdvX
	Gkye16UiDtG58sfE=
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8875883a91.64.1798178226650;
        Thu, 24 Dec 2026 21:57:06 -0800 (PST)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com. [74.125.82.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm13698339a91.3.2026.12.24.21.57.05
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:57:05 -0800 (PST)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4709364c88.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:57:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSg+l+RcqrN1IRy/w5CX3MmwKDhI3kqlj7L+zOYvUGOZxUoAuXgEVv0Zx4rlUUagnN6WnHgL31ul37@vger.kernel.org
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id
 a92af1059eb24-1c9b731b864mr10088257c88.15.1798178224800; Thu, 24 Dec 2026
 21:57:04 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5LuK5LqV5a+b5aSn?= <kimai@floating-gate.com>
Date: Fri, 25 Dec 2026 14:56:53 +0900
X-Gmail-Original-Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
X-Gm-Features: Aa3M54ovFNezdjqZcK4jfK-BDWplrc1s6KOSrLtgrZtjr5fnqEVUDjt1GhPrICU
Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
Subject: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, regressions@lists.linux.dev, 
	linux-sunxi@lists.linux.dev, linux-gpio@vger.kernel.org, pmazzini@gmail.com, 
	linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I have confirmed a regression in Linux 7.3.11 on the Radxa Cubie A5E
(Allwinner A527).

Test results using the same board and USB root filesystem:

  * Vanilla Linux 7.3.10: boots successfully, SSH accessible.

  * Vanilla Linux 7.3.11: fails to boot successfully.

  * Linux 7.3.11 with e7876aaca263 reverted: boots successfully, SSH accessible.

All three builds used the official kernel.org source tarballs and
equivalent kernel configurations. No additional kernel source patches
or out-of-tree modules were used, except for the revert in the third
test.

With vanilla 7.3.11, the LED heartbeat was observed on the first
attempt but not on the second. The USB root partition remained
byte-for-byte identical to the original image after both attempts,
with no persistent boot logs. As UART is unavailable on my board, I
could not determine the exact failure stage.

The culprit is:

e7876aaca263bc59982821b2c60f5239976888e5
("arm64: dts: allwinner: a523: drop the PA GPIO interrupt")

This commit depends on the following upstream driver fix, which
appears to be missing from 7.3.y:

c91d61f68440579b3cf7d802e939217c336ac938
("pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs")

Removing the PA interrupt entry without the corresponding pinctrl
driver changes leaves the IRQ bank numbering inconsistent.

This backport dependency was also raised during the original patch review:
https://patchwork.armbian.eu/project/patchwork/patch/20261210152926.355111-4-pmazzini@gmail.com/

Detailed test results, kernel configurations, build audits, and boot
logs are available here:
https://github.com/canta-9142/cubie-a5e_7-3-11_regression-test/blob/main/RESULTS.md

Reproducible NixOS test configurations are available in the same repository.

Could e7876aaca263 be reverted in 7.3.y until the corresponding
pinctrl fix can be backported?

#regzbot introduced: e7876aaca263bc59982821b2c60f5239976888e5

Thanks,
Kanta Imai
