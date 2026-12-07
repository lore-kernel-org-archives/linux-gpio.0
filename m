Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649318;
	b=ZEdwss3KpbN3PZdw6xhUo56tsO8iPnWiQ4nBfeicA7+dBX2If0TTfASCdYtKfmJI6nN0
	 mrtCi9Nv8bd8Q3mC0Hkbig2MqRgD0/03s6HF1vIc2Uf5b+HKTwb3/2w/UYCFKdHSiFVvr
	 hcnQncTbBIbVGNcgF9GVKkjDEWoYqZz/LgdJpr4nv4JYvWS11NkJ/PbAwmdM2D3ljG0n9
	 i8TzMsP+d3dbbX7MaQq+rENlYR6IHMZ3yh6oBeFm/KLPmRnsRI7HzosJMpUiIr+Kfz/Iz
	 3xfUcUyPqLN/fWZ8Yiv04CtzN763eUyJJstDpePslHxS4e22VUYYbzcEFXOOPLsVyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
	b=CAnu5Gd4gZM/us5QGiBe1QaDi26atsi1G5+HFj7MJUYKpL8m8ZhuogTiOMhFq7Xo6pzF
	 ehDNLeP26R1awENLiYpH1PW2e5FR17PDpgZmbBZGvoKW3KLmRUrLLuIGHNOmgIr8y+1+a
	 m4MHwsM7eeEghNRI80kruuy/jn0Kf4WdqcvKTXzXRYoxqmrfgROgjHRiUd04iov5mmAPJ
	 XmzIo1HSNQa1PcTD0l7lwVNYZw32X92sFga9qaaFsv+y6mJWJYDT4UyHlU4EZk7Jed307
	 62toX8fbUiP03nmBeoDIZVvsR+ndE3yVWiUUTYsLvNhJfjDZhqrq7VfN6MN8wJ10Ypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B5F606A338
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 13:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B5F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so3480881c88.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 05:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649317; x=1797254117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=z3HPwdLi7xPVZ0rIBADogaLwXqqOLlXoXbG2jfi3+mK03+zl4YriNgkSz2Pjq+aMVu
         UuyrxeG9L76d7CnJcCFzenb5IMo8If80mWG64JtpuB2umUvRgMwqYC9z2k3oWS6rGoIz
         HBJqPR9JXMLwcBZXbuSmNwv0VtB//qQTMnhZj0rLjugmfhSUSmhYCAVOhxUtKF2vnHgK
         pPxRx2LWzK/onbboeTQ+xkg972yUkHfO4ZxxjiUfYxZDJxSv7puCyW2BEQtIxK5riNvE
         jE1GbfLzI6JwRD2iWu/kBmIQ8WjTzB0gT1Aq5bwAllxqis4vr7qYofxqFQP2q7Cso0do
         7X5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649317; x=1797254117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=Zxh9gUgXaF6ZmHx2lbdYWANeKvfTMbru6Sjq/bEfTtD6M7ieMAWdJRv3M/+1CpOuG2
         mB6OAvuJkJnzO7jMWwSgILlNl14zD6u8Jh02z7gSCI93TMr1eDK4PTOUEKlHK3c0SEGZ
         iLFbOZhKDYSk36CRF8g9L/V0d+wWFV7Yt8rwLWXb2qBtnNZc08efp5adsA80c09Cgqrs
         8xv+MLnN7v3hrhOOI2c7UZBSlty+5olUTmifs5U6EUvZQuE4u9MpW+34bjQdadDsDqrw
         V4KUIbFG/GNJArBiAIBv4G9+pxyJHusaC9esU5N4+nq55yjfdOnCuybdZ4ET/hMD47OH
         GYcQ==
X-Forwarded-Encrypted: i=1; AL+hErEMWzaFREtpzYZuNRvZPFNXgkMttSCyy00Ca0OC6FqEBaXq6/PVtMBoh6XcNC92KO01bfN/8E4Btrc9@vger.kernel.org
X-Gm-Message-State: AB4q+uGIB7SU2IbptktoPPA+8G+qCliKCKykiJiY6L6W5vatJvpd0AFE
	8UUsDg5ntCJC3KRZ35pA0QQucTIZn1J3yfhbLiqm2X7TkTRkb3w93SO9
X-Gm-Gg: AZFdTZfiJ5LVja8f/tefIYTqcVMYVKiQHdkk15YLm6321VoyKt5kDxOVO80ipEjwG27
	7qFVdN/AaLuQUEXkojbtOsItjZG3JxMO9HPW7ntd53/hk/X41T4sMe/TcXIa4kBv5GzPem5gKwT
	korilpXRgZy4bIm3AgPPTcykVp/HxAyfkMd5ukMQzYpCHPwMNlr/mC8IF2uX79NDn/tUAVMIoU4
	VvDWnyYneIRXFHydd6a+/YKLuEL/8Mf8avAQcglfBZ/tr5QCcphXeGjmb9JFnuxOnyq6w8zSrx5
	Pb7r6O29pj3C49okhyXnBKdxBTsoQ71AeNNsXEDfdHDhRFETiVMNpUPeG6/P+uMGQGX5LUNygp1
	7sRB+a1XRSP1RImR8AQ4ya2RvIkzMcIL9YMci6+pzxXv0OGr8B+rdmZ2mFB35P3BkgQCqaFb1Mg
	vmPVH1wgD7Yo9ueQRaDjaf3QPcZTbJlF75tqbO+yTHyyVtgb56E3rw+bTViBxzLZjR8IttzpHu9
	+cSzdMeSukby0EKwbxhAkaGfjcioJlNkc/txQpBW6D/AVPXpACOiOMiAV3CeXo6hDDguauIjl4X
	FP3eUXNJ6/1HS+nnZA6ozwOxM9TaoB/pnWJ5ixb8JOPPUAADnElfaeZU3JsD1Rn9kn8IDK4vusK
	e
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr15858900eec.21.1796649316928;
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm49476066eec.21.2026.12.07.05.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
From: pg.radadia@gmail.com
To: stable@vger.kernel.org
Cc: Greg KH <greg@kroah.com>,
	Sasha Levin <sashal@kernel.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v4 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:44:56 +0530
Message-ID: <20261207131456.18658-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120753-purse-grandson-76e2@gregkh>
References: <2026120753-purse-grandson-76e2@gregkh>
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

From: Bartosz Golaszewski <brgl@kernel.org>

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d upstream.

Currently the pinctrl GPIO helpers all take a number from the global
GPIO numberspace - of which we're trying to get rid of as argument.

These helpers are almost universally called from GPIOLIB driver
callbacks which take a pointer to the backing gpio_chip and the
controller-relative offset as arguments.

Let's provide improved variants of these functions that match the
GPIOLIB signatures as the first step in removing the older flavor.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: Backport only the <linux/gpio/driver.h> include hunk.
The 6.6.y GPIO direction helpers dereference struct gpio_chip, but its
definition was only included indirectly when CONFIG_GPIOLIB=y. This
fixes the build with CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n; the GPIO
helper rework in the rest of the upstream commit is not backported.]
Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
Changes in v4:
- Preserve the original upstream commit message and trailers, as Greg
  confirmed in reply to v3.
- Use the standard "commit <sha1> upstream." marker.
- Explain the include-only partial backport in a bracketed note.
- No code changes from v3.

 drivers/pinctrl/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index f8d084f9f..66dbefcb5 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -23,6 +23,8 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 
+#include <linux/gpio/driver.h>
+
 #include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/devinfo.h>
 #include <linux/pinctrl/machine.h>
-- 
2.43.0
