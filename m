Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577657;
	b=kN5z4QdH2czoKIWzHUm33Jua3LZNPrxDx9JAjmAuvM4bCETpMowl+l8qgnUlD7SkBpFo
	 xvDE96jGzYU4Mt+dGnhYwUCPEHZ1AqozIEpjV5MZ5+QNVDsETOQbfAnA8dUYZpo7w8hXV
	 oUv+lYA+lY8WSQDSAeDOMCg7P7a8xvr81fF+P1Lg6wUEcpLyI2n4nu1ymW/1XkkwHjNqd
	 K5669A9b7oa1IKyWg2V3t5bhGtiNnnsAzX9OdzTLDkuFbimk52IJ/HwKNmfO9FLdy1Bps
	 Mnm9L/Q6IQoOVdCPXpcnHTA6nVxo8zXWxTNY+Qv6T/t9MlraiT1jEmmHmv0+eI2r6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
	b=ZWTv48nb+Not2cICpxKIbklLY/blTLZKZDzrHsHgXo8TFqJFP/06X5kijRZdLcM+Ix4b
	 snskvhjKgCbDueHZRhBUlPQT9ztrRqyn+YaK91qOX4HD+6WSRP4jy9F51vJ5XxDOp+3w0
	 4m+It2DO7JzIdDGdpG2DebtGPZPpCqnDolQBkQzR9gwDzta/Rjw1DMxqZovcMBP1buB/B
	 BNXjL/epJD5i1uwbSs9dKWxWSigmbsEZIEG7L1VviDPC64QfvcJH89qdI/DqtUu77Lup7
	 XDjy8ViHQpdnro7h1gZjsrJfzlL82XGTg0NVge4SG5cLzf3peTm8DgmNVsXlwPPPNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHRTwWwH;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AD7606A324
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 17:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AD7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHRTwWwH
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5249558c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 09:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577656; x=1797182456; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=eHRTwWwHr+UTYox405soMO5afEL1wVVOgVg//vlOULWslWO8jizWrol6l3x6kEO/nw
         mMxZXhJKpPkk4gcfRNk5czvbNnikVaHM7L6G4qVwyuKrj0a8MGOxco+z6Z7DP+9usJ08
         z9LzCu3SNlFNZzdzqEcMb+MgT5TX340kC2wM+oQwh/RETsDjpU2dFjoPVaG0o96bB5+q
         sl9EVbLP/nG20wlr6U3qpyoLeGU9QuBcefWwSSWv7ZSop5hdeThejtECymvzL7ZX9yYu
         6Czw3fRD+8/klpOfuI5caxUNpGrDRHFOK2CATYonOD98d6PwTTD8oLIOI6itnpdko3wJ
         ENXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577656; x=1797182456;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=pOM9Tvoa/bV0U9mjbekpHjzyy88XagxOq8oGl2mgf1EJyw3RFvQ0N6WQJu0f1LCMG2
         CiHQjbgh3OF6A3o6SA8/trF9BE2AtRg+hHLop8cdho+hU8ZJfvz/jc8SXMe+YNIlKIoD
         wwtmubIFGt/WosLEJig+LHjCn6ALBbheEwGK+pp4uxPPQ3xSaECSTrCXJdrDbpONEKsJ
         2oCgcoZpA1d7HU59yMhs+OYZjcV+q8qH9dz6BSnybF72NXqXopYyXqkv0qZBEuaprWgK
         EgNBWwXPt60SLukQvhMCPAZpvBmOUnATP6ytR5oeXv2YfSFWbycUB8itmK+x47YVhLKy
         TU+A==
X-Forwarded-Encrypted: i=1; AL+hErFWcmW4LvyX9liradGm88tufpuIieXM/t/8r2uAS9z5mwSnYepfzO5doz66Bum+nuBXerzIiRlxTiWg@vger.kernel.org
X-Gm-Message-State: APuU4Z+b0WDPTkLmuLC/A6OaU08rvzXT2pGuAQcb9Rr3tf4Z6STL4HQK
	lyPV42Xl6sdzj4Yc6QESrpg7CyqDvzrm1U65rCKJdYu+YziqcVZ9YaEk0AKGVZ+687Yg5L4n37a
	KMeuIbm3akg==
X-Received: from dloo28-n1.prod.google.com ([2002:a05:7023:a5c:10b0:199:f7f6:16f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b14a:20b0:199:4f68:7710
 with SMTP id a92af1059eb24-1b5d7064481mr7655712c88.2.1796577655780; Sun, 06
 Dec 2026 09:20:55 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:49 -0800
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-1-irogers@google.com>
Subject: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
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
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep pin
controller modules pinned while consumers hold pinmux reservations.

An audit of all struct pinctrl_desc initializers in drivers/pinctrl/
found three modular (tristate) drivers that omit .owner = THIS_MODULE,
leaving pctldev->owner as NULL so try_module_get(NULL) silently no-ops:

  1. pinctrl-apple-gpio (CONFIG_PINCTRL_APPLE_GPIO=m)
  2. pinctrl-max77620 (CONFIG_PINCTRL_MAX77620=m)
  3. pinctrl-bcm4908 (CONFIG_PINCTRL_BCM4908=m)

All other pinctrl_desc sites without static .owner are either bool-only
drivers or assign .owner dynamically at probe time.

Background: Following the Linux Plumbers Conference discussion [1], the
__must_init macro (wrapping Clang's require_explicit_initialization
attribute) has been queued in driver-core-next for v7.5-rc1 (commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
its initial user on struct kobj_type::release). Fixing these modular
drivers now prepares for follow-up __must_init annotations on
struct pinctrl_desc::owner after v7.5-rc1 lands.

[1] https://lpc.events/event/20/contributions/2392/

Tooling note: An AI coding assistant helped scan struct pinctrl_desc
call sites, verify Kconfig tristate eligibility and Fixes commits, and
draft the changelogs. All three drivers were build-tested as modules
with LLVM=1 (pinctrl-apple-gpio on arm64 allmodconfig; pinctrl-max77620
and pinctrl-bcm4908 on x86_64 allmodconfig) and checked with
scripts/checkpatch.pl --strict; not runtime-tested on hardware.

Ian Rogers (3):
  pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
  pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
  pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 drivers/pinctrl/pinctrl-apple-gpio.c  | 1 +
 drivers/pinctrl/pinctrl-max77620.c    | 1 +
 3 files changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891
-- 
2.56.1.915.g69d5ec7298-goog

