Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577665;
	b=MTFZiyIav4gWQQ91dWE39ZVTfDOzUJIwu72Khv0590k23iXKTVL+f8r2hqNcGEDxiFTv
	 PZCqtLw9BQX64rWo7XadV5jgpQYY+zbPgbCJaBsREFuR9zqww5ePJDNr0jB5OM48IjM11
	 6WAgqvdWE7BJ7JKcf4BhUYVEDT5xqjL+dwu2BDaC6vMNQVxISMO9XGLUGDkxXEXwjGR83
	 MF/3/HpBhNoiqFWdFcegdni05wDxbTCeC3RQ77k4Sazpps4r3vdp21g/XvMyYvecrMmMi
	 3kxgfDPt02wjtbf8gtbW6tJ0DAAxDWT4rZS7H0Ivq9sU4QIHLE86asn5l9xJDcOOSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
	b=te9l63X1AUIRlxS6XBDcn5x77VBrmawoJ/4u64mz9fnfweiVXEZBQl9BWQwHbX1oxyqR
	 21hY0evXqRy+mWBUWYBTTZY+qnhL3guXv6LqRO7NcNr4BhgtK/gi7NJBv1Ff9kRLUvEY/
	 B6BxlvNYhMVWGQVBYWkwveJ7G6v1gcmEIMWr+HiKJn7cL1LJhczRqJY8GHBH48Tfv6k/j
	 KuUo4g0+42sWnwA/KCYZaog7QAR+NFNxCEVIVtx+NmXEjWrUKBAw+p6NDd9ZAnC+YnFHZ
	 vStz0CSXvhV8FOwDYPdZPZkUs9Zrer++p9pHnjpg/gy/buFylYoN0pO6oFULCGiidhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IOUaKjfs;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC0D606A334
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC0D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IOUaKjfs
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso2961448b6e.1
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 09:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577664; x=1797182464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=IOUaKjfsS7sRgw79INiFoyhcrWgO769c7IKaynvo8nKiE6BE1udeTuBdOmAUk5fGAj
         oxtWH7gG5fkzDikdK4NTm4MmfN0Xyu7S4cIhYU5KDhhN8vmPQ1l9TfQh03XBH96oe7ZB
         xpXURXch/eMP9Qzg6vsgpeiMVeY7GxtKvnm2x7DeKjDSgiCVUEGP1EgLP75Pq9kDsyYX
         jDJY6N9PjFFIUkFgdACQs97dOkpwlWfXMubQapca85YbYIky1VRw7mkLIr4b4zg/x52n
         HWvIZmScdOmC/nYijG9EMc3YFSQANRukg3MOGF7JoKoEfJnRlFyyXhWel1tTw8HN5H9x
         UCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577664; x=1797182464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=kIFiWFeLsHHTG3hq74aUTu6pKA1dEHS7r7PZCzSO96LwGlSBbfMeNuyySXam7GhzcH
         ylszLagLvMDNJ4OD/Kft6Sh2aVULdgTilX7BZVsxjDHD1V72ADCwvjk1MICvfeV3Mmkq
         XR3a5dhparp25f0kMzEmO8PpnsPPA4gXQv5+hdMpKbkjlAYEkVEPpTCypWURvxnyADvQ
         QBStvmn/A+B6FxibQPtX7D8L2LnGnEza5j/PrQi6mWk5zrpB5Z0K7GdM3uv0NR7oWMFi
         PY9fzuTwEt+Rx7m5thu38oNgtnl20Bq2aa+SM6y3NNgaUCjNUa/3N0FJ23ePQzwKWKeQ
         csgQ==
X-Forwarded-Encrypted: i=1; AL+hErGw7cq8nveUImLUWeKPdf18sV92vuLxfTlqhSDsHUCdo+O7002VKmsxghH3IZZz0WnKWC7MdA02yAAn@vger.kernel.org
X-Gm-Message-State: APuU4Z9+c3obyEswmpPKl80hnIevuR/dTgUiuU6H+QE5HKtnMMYpKHly
	PS/0dj13IzWc4M/LfEHJ/phixRmW82oZEqtu7MJ8c6oUYx8kf9LQMTSqqC7Ia/W+dUyDQF3RImm
	12xbl3nKCeA==
X-Received: from iobp27-n1.prod.google.com ([2002:a05:6602:869b:10b0:9c7:6571:3e03])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e85:b0:4f4:3790:65fd
 with SMTP id 5614622812f47-57f20740b9bmr6933129b6e.29.1796577664077; Sun, 06
 Dec 2026 09:21:04 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:52 -0800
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
Message-ID: <20261206172052.3906812-4-irogers@google.com>
Subject: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc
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

Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
copies it verbatim before calling devm_pinctrl_register()),
pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
without taking a module reference. When built as a module
(CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
are actively using its pins.

Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.

Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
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

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/bcm/pinctrl-bcm4908.c b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
index 3ccfc45f7a8d..5e822ac0621e 100644
--- a/drivers/pinctrl/bcm/pinctrl-bcm4908.c
+++ b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
@@ -457,6 +457,7 @@ static const struct pinmux_ops bcm4908_pinctrl_pmxops = {
 
 static const struct pinctrl_desc bcm4908_pinctrl_desc = {
 	.name = "bcm4908-pinctrl",
+	.owner = THIS_MODULE,
 	.pctlops = &bcm4908_pinctrl_ops,
 	.pmxops = &bcm4908_pinctrl_pmxops,
 };
-- 
2.56.1.915.g69d5ec7298-goog

