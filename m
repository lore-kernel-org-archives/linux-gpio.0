Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577662;
	b=RZFDljHR0rClKq4BQdj4Xnc0Dw2Z8ZEdNO4qQ1UiH/dQdlSFAaAVEi/QdXz/WRFKSZfr
	 bUurRvNd1Fs7XF7cA9w8wEBVjLByyYhk2r9UQT7jMOzcvo2sfYZ0GvV91qsj6Mmb2TYfM
	 uSJCQmTSfUGvU4o8bh7bzkw3W86zU/0SoC6jxFX3b7fiI3w2JbYRdAv3/EpxRTCLFV8ms
	 CGBG0vsjfniItTm24V+XxWQ3i8tPe+qxLDoqiJbq96I+ex3QCFbCxrX8w7B2QZmw0GBpb
	 J7JRSxnVZ2BZJ1Ho8sIGmlZ2cBrdYlUl3fVMS4+LR3L/leT/wKrqpmfNnoPzdzEnAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
	b=gsm5mEYZrWszLulYMHL9Wf0s+wvch4iWZVBepNUOGciIG+ZfuSrZPiJLF/oLjQb8lLri
	 VJRdnbH/8dG7KJ+yD1+AtIKKKJlh0/uj7FP8b93lBNzo6YwiZCaLxDPgH0rHU/GXP/cbC
	 FyqstRmRsLZfvtdDvolP2HZRXpaFmKiDvh4pFvzsVgCgkP4dd3ZTIS5LPqNMem47CQuxO
	 tP76sAud88WAJAElcadn841oiCazhBx0EBLyoXGaPOJJGfYuMnLRsEJQ6PHQabGIPtnxH
	 57NLLEWe55mqWauxuh1owr6+5YDZwCieghcfMMJKnqk0J4UTMrD7W/lzGN5ZIhI/Mfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkmWE56m;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B52606A681
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B52606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkmWE56m
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so1493753eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577660; x=1797182460; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=pkmWE56mh4yg0U1sc5u0qv4jYJBKDoWtU7NxILXl3xI4mPoSbe3qeKwha48KqtYRva
         mQ0D5ofprlHXPJCZnL34MHwtVO9CNr2b7IyczA9omdcmZlI9PyqGSjZDksG07Ewlcq4g
         NY7ykooGX4EqXc7P/P0i00nGTt2z5I9zZmGk6+cwqWzY6tyeupCyDiNQcxPA5qkIRtFg
         lOL0TGB8CR/2n5tv3G+6uJ4a3uaIerLt6661of6daXrbHIhN+OLRcnrROAGrPPUD1tSA
         uOOqtDR8Eu/dfrE24+71d+9LJ1Z+3RWZ54muddV6zFRM15+cSGhffm8BdUD9ObwDQ7bj
         Nq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577660; x=1797182460;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=Z2tB6T2e6x1IAj2up5U0fEaHi6S6MajujDlkWohWA4b5tc2+ahn89i7tudM5TmTAiU
         Zf9EPcckl1OR3X4bsMkAcHszQWULFw9MBnWZThWapNNrn/+IvVHyxnwLRyPXA7Br4Ja+
         mOQTILFzNVkLDvQ3rIXOjunqIKP/8az1+dex/xzDVgl9/rtckr/h4B6hvM3LHsxzIKM1
         96lwc3/aYSR6y9Hn34c4V2CCML8nzuxE92E+G5bQZvdMPBz65u4/yktI+lNVSKGltKzF
         +/1ohFI6ckRpeE8BDK1i08ZknU6TNM+jRGO6vuI/85NFJmDCk4hgTmtM+oYQaOiTLXaI
         5k2w==
X-Forwarded-Encrypted: i=1; AL+hErF2eMcO1TFsXSxw2DPJrjPVeO+3VtOdGbewh7VDcUMVN8rqZF6HnrkkjdyoABU/uE28t1UMLTaFn2V4@vger.kernel.org
X-Gm-Message-State: AB4q+uHfg9G/stZiGRVI36rGGBZquPidih4G3y4nufLDW7+lwm8U4tk4
	XRi7Fq42REpfcFmh0x7ktBA68+PN/+0o9NF+iqaijqqZAv1/WIAlfhHJA4mMHcAWPp+2NPlsz7i
	uakGGXrXy2Q==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6f0b:b0:387:474a:c46c
 with SMTP id 5a478bee46e88-38752139e7dmr8586121eec.12.1796577660095; Sun, 06
 Dec 2026 09:21:00 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:51 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-3-irogers@google.com>
Subject: [PATCH 2/3] pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because max77620_pinctrl_desc omits .owner, pctldev->owner remains NULL
and try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_MAX77620=m), the
driver can be unloaded while consumers are actively using its pins.

Set .owner = THIS_MODULE in max77620_pinctrl_desc.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/pinctrl-max77620.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..1741b430e379 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -539,6 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 };
 
 static struct pinctrl_desc max77620_pinctrl_desc = {
+	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
 	.confops = &max77620_pinconf_ops,
-- 
2.56.1.915.g69d5ec7298-goog

