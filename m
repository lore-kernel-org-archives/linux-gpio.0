Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452758;
	b=Z4XMpPE4sz9Yn5yGYAkGB/rN9VjV9VW8PTb5YO+OZwkdX5iSyEkwEd1uL0YgTGHZb4Zv
	 Swg1ewIRypK7/KpMSVxGVG8v1TCfJlLDSU2zIG7xOunKHcyJleu0T70+UCcFiHNLCZHp3
	 5RjGVox9zHxQlMR38LL2b7iClMqWqyuGCsP75w6B4YIN+nufYKg8DikndgLZ37+8nv+Ss
	 F7AapTv9rjOH/DPmGwDWN2fOy1MYj/wbvixs/WjKtCGHwTDJQVjZd9FXj2JXP7VN+ATzO
	 8QveFRZzwOyEcfdkKOZTN/L509Ehh1y0qfM+jsVRrHnX+wXAqiP83la1GEc0w4JP+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
	b=j8JTa8ccVqb8qaPGH8NT7d+/JkRcsA/2pz4huqW+5Z6+4vYkLGpj1IiWfCn5EcRg+U5H
	 Y/HIGqarDjkUjffdZiT+deQfsQLUOUU9ccmEkdOHosndeHSJg/lBGezvc9wKDK2B27anz
	 URbZy55IAM9f1iZHuQInmk0/Lc7rUVEsN0vFNWDh27TQyCXOHAyswAsz7g5NGCH9Hg4PW
	 x0sJ2K0MIgukpBsuSLFolUHxyHf1ecT6U1ub58wnt0BGVuvAy0gmpobrlZ+uIkSqlHrn3
	 Ax3LDDrMmTNMY3jPnbGonq2MLBz9/K7fWMxDJEEfp21HaDPaER2+uVGssB04YVIUU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71397606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71397606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so12475eec.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452757; x=1797057557; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=nDhxWYGtdinL+6K2zyz5+8wo9z5qe2jKErEuGHxrvgS5ho8RVUFehSa8MYqdzmT8J6
         zMiTVKFyZgUoq0PzMn/ikJCnY1teO3Bjfz6SJY7ZIap7Nv5yuGvVruXTlW52Tj9iq6lB
         GUN84pEc+WutPhjHoZCtoB/SjEv8GQA9pJ7zC1ZuDLmtwRF7hqJ/O13FnTFU+HjhEhKS
         mwyTNsIXtGcFu9DqgW/x2Ql0nwXOE+qAWEoiqzdfrRA4fdvF9e/Ww8OuRscZPXML6gIV
         LzBeG38Akp392HaG++Jh3/wAMJVncGcXBMhY/sGKdMDQUrSueqbqa773lTpCiw/5dXyG
         Uciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452757; x=1797057557;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=ronza7IXNYRjpeoFo8th4WKg/b4a91vRVhfsMRezuVS9Bk5/x40LaitRQWvSWzEZI/
         a/YpXXc4zPgDU7cctGryEOSGiz+093tdn3kjPiSNPoTacVqsht2LC9omqGsQ2MrvRc9j
         RALwF0QCJUf1EhObJgbh/LHDe9JNgS7PQHV7IhfPgDHGQ6cAdNpU0bVzUgTNIQ1FWTzf
         HCVpLXJ/hUQJ4T9aVDcgE8fCKbCBnd6RyWkgIw9QoX/cNd+fNFLTd6vTs8lIzQySBDfs
         bhz2RPVJDm4fzgOVV+vlW9NvZ0rO7iOtE8uu+dvzO+d8UTMw+RE4vO9ImsDeiGqFPY3w
         RWyw==
X-Forwarded-Encrypted: i=1; AL+hErHooE+0I1IKMQ1x5Yoe9pufONsOcVRJKGnvmwJ8GJMQ6znbKL4E0F6ZTc2v6YCYowMSrkUFAim8hcUT@vger.kernel.org
X-Gm-Message-State: AB4q+uHpjIypk3RGZqdRnE5I/teS87nj+gcPA2cji+G9F3k3x+9tEtcN
	reMCPlvv+D2KN8xjiC1L3z78HoEefh1LqPXDNimGJ9YYlG1uPJL69UnR
X-Gm-Gg: AZFdTZeBNs5C0mDk2iAulWT5UCisJrSH2E4TEu7yAl3y8uP1vqISlnpHaAN4p9UKEPE
	3z0qWc9QKdJJHnvkPNHhDCavCQlWggBevGAIcfSu2HyF+FASEcDSHwM6bJAeTbY2u1zJp05DcHJ
	ZP2QgzftdzhNF7PHkbBhsWCC1UO5IOBHrpuOCgumFfCzahUqzVP3R0Ihyr3MlHEHNJzW9bLr3XD
	mPEjhwoUyDuNz7tOI4g0bG2IwPlehPsof7MhSWwFdOPHJWQ/EkByq2BUnob67LFmn4v7I4uRjK8
	fUKehHK/TPasdCV/3Farm0SBP2UpSt4gFGJwkxU70YaWLpaqWUqXxo1Y678IQdDRDRQTH4V4C4U
	Zf9jXetyprfRQzmRR1FGRpSNnwvj+TlXPJXV7VBjB+ZlxF5wAB68CmbqtcPo1ICg9jKj/NRbf/i
	2anw+Lsno/yy1bg/vLXxhPQyBTYQIKwoguaFY4P2fbaIz6UzBU4xh9RYR/3HMzWYTzQBm6OciX0
	GqHQTXT2V+QkSNCU7amj4xaQZGFtjRHCL03DscJWZaOOXwH8FYSZCg1qZcIXS+vzmk71zWNChs3
	Lqnbg9Bv4f9AmkEkBr6nUGP8UHm6/tEIV14UemOuzqHJgRJXHGVbpHTpYVBZRTUJHiXkWOqRbHu
	mBUms/3oG50D6E5hIBMLTYqXZbGeP8xTZTDKBSVU=
X-Received: by 2002:a05:7300:8d:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38751fc5b63mr4103167eec.3.1796452756579;
        Fri, 04 Dec 2026 22:39:16 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:15 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Date: Fri, 04 Dec 2026 22:38:28 -0800
Message-Id: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAGWxE2sC/yWMSwqAMAwFryJZG/BTKngVcaE11YhUaf2BeHejb
 h7Mg5kLAnmmAGV0gaedA89OII0jMEPjekLuhCFLMp3K4MLOrH5Ce7i5I7R8otJK6dzkTdFaEHH
 xJPcXreqfw9aOZNa3BPf9ABoSAQd2AAAA
X-Change-ID: 20261202-pinctrl-fwnode-fix-464463c3a7bf
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Several pinctrl drivers for MFD or auxiliary sub-devices call
device_set_node() or device_set_of_node_from_dev() during probe to
attach a parent or child firmware node onto their registered device.
Doing so mutates dev->fwnode or dev->of_node concurrently with sysfs
readers such as uevent_show() and causes firmware node reference count
underflows, out-of-sync OF/fwnode pointers (as in pinctrl-max7360, which
also risks secondary software node underflows), or premature software
node teardown when platform_device_release() runs. In addition,
pinctrl-da9062 overwrites an MFD_CELL_OF child DT node without dropping
its reference, and pinctrl-cs42l43 drops an OF "pinctrl" child reference
via devres while the device still holds it (causing a double-put and
potential UAF on dynamic OF nodes) while also falling back to the parent
codec OF node when the optional child is absent.

First factor out DT controller scanning into dt_find_controller() and
fix non-hog DT lookups so sibling devices sharing a controller's DT node
do not try to re-claim hogs via get_pinctrl_dev_from_of_node(). Then,
instead of mutating registered devices in probe, add an optional fwnode
field to struct pinctrl_desc (mirroring struct gpio_chip). Keep the
pinctrl core DT-agnostic by holding firmware node references in
struct pinctrl_dev and struct pinctrl, replacing
get_pinctrl_dev_from_of_node() with get_pinctrl_dev_from_fwnode(), and
releasing both references before freeing them on teardown.

Update all nine affected drivers in drivers/pinctrl/ to pass their
controller or GPIO chip firmware nodes directly via pinctrl_desc.fwnode
and gpio_chip.fwnode, leaving no device_set_node() or
device_set_of_node_from_dev() calls in drivers/pinctrl/. For
pinctrl-cs42l43, restore NULL when an OF parent lacks an optional
"pinctrl" child node, drop the manual fwnode->dev assignment so
gdev->dev manages fw_devlink ownership, and release its firmware node
reference when probe returns instead of via devres.

Dropping pinctrl-cs42l43's probe reference on return relies on the
companion patch "gpiolib: Hold firmware node reference for gpio_device
lifetime" so gdev->dev holds its own reference across device_del() and
for any userspace chardev lifetime (because pinctrl is registered first
in cs42l43, devres teardown keeps the node referenced by pinctrl core
until gpiochip_remove() returns). That gpiolib fix in turn depends on
"driver core: swnode: fix release with shared primary fwnode":
https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (12):
      pinctrl: devicetree: Factor out dt_find_controller() helper
      pinctrl: devicetree: Do not re-claim hogs for sibling devices
      pinctrl: Add optional fwnode to struct pinctrl_desc
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

 drivers/pinctrl/cirrus/pinctrl-cs42l43.c     | 36 +++++------
 drivers/pinctrl/cirrus/pinctrl-madera-core.c |  3 +-
 drivers/pinctrl/core.c                       | 18 ++++--
 drivers/pinctrl/core.h                       | 10 ++-
 drivers/pinctrl/devicetree.c                 | 91 ++++++++++++++--------------
 drivers/pinctrl/pinctrl-as3722.c             |  4 +-
 drivers/pinctrl/pinctrl-da9062.c             |  3 +-
 drivers/pinctrl/pinctrl-ep93xx.c             |  4 +-
 drivers/pinctrl/pinctrl-max7360.c            |  7 ++-
 drivers/pinctrl/pinctrl-max77620.c           |  3 +-
 drivers/pinctrl/pinctrl-pef2256.c            |  4 +-
 drivers/pinctrl/pinctrl-rk805.c              |  4 +-
 include/linux/pinctrl/pinctrl.h              |  5 ++
 13 files changed, 102 insertions(+), 90 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

