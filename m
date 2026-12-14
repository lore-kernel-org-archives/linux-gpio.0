Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214592;
	b=24eOECDgamZATzggAx8atQI0qSelv60iYTbtG1MjWeDxoEFOZ8un5Qcs1X5EvBrDIuim
	 F4ktncwjoBZbOU+Q4KVomn74QZStn0sWKwASu2HRQeJYGzs3YCrbBWxzyVk+s3ekVSkwz
	 hy4H65RIzh7xNBelpUxsKfkQQtM1tXWUBGpRtCuRdqmcBBZqeij1bATcb4eWkEkVLRa+I
	 tOeIyzMW+yErXgM0L2GH0AGbI/PDhUTa61QTt0IoMcpZcdGkpz7HYH7I06XuTv+0ulXDT
	 b/ICH9TKcB92PQHtPbDT+P3coPV6uPO4prfrpPVMAjJUfNpeqEvpOyp11DuLr4lQ2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214592;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7CdSaB2a2IAwY27ipYR1GbTwNMtynRY9KoIN9DYykJo=;
	b=r9ECeTr0bQl5thmsQNXPH1QUYasAqUDynMYlFy/f+YYD+UhAcpo1uesJgQ1t6qWIOM8Z
	 7iqiK8KNJasc3rBujiRVehkqWlSSXG4S9IZPc+48hjFpxqRSm0uAWLFE90kYsD2Z3fjHl
	 inf4ZeL5OvkAN+Md0Bo5xIp7QcNm14ANrAnWkm5p41uA4EK/idg7kw2gae77RbxE1M8tK
	 Rh/jn1LA62f1aIauFO0RjczXrVHLSt+Ad4O76Vl7tZ3CSOcDUxLA2zdLg7rJS1u925Cbk
	 WKNUCkGbe3zhOZPJZ0esV5t5ouw9Qvpq91EBMxge47BauztnEJN3XUzIrRvRN4WylyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497AA606A31D;
	Mon, 14 Dec 2026 02:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07919353|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00317827-0.000156856-0.996665;FP=16713864537548091361|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kNCzOK5_1797214580;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kNCzOK5_1797214580 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 10:16:20 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: andrea.porta@suse.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	iivanov@suse.de,
	phil@raspberrypi.com,
	wangxiaolei01@kaihong.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
Date: Mon, 14 Dec 2026 02:16:14 +0000
Message-Id: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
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
Content-Transfer-Encoding: 8bit

This series contains two independent changes to the RP1 pinctrl driver:
a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
code and a small leak.  They do not depend on each other.

Patch 1 makes the gpio, RIO and pads regmaps use raw spinlocks.  The
gpio irq_chip callbacks run in atomic context -- irq_set_type() is
called with the irq descriptor's raw spinlock held, and the driver
itself disables preemption and interrupts while touching the registers.
The gpio chip is also declared non-sleeping, so ->get(), ->set(),
->get_direction() and ->set_config() can run in atomic context as well:
the first three reach the RIO regmap, and ->set_config() ends up in the
pinconf callbacks that program the pads regmap.  On PREEMPT_RT all three
regmaps use the default spinlock_t, which becomes a sleepable
rt_spin_lock, so writing a register field from those contexts sleeps
and triggers "sleeping function called from invalid context".

The rio regmap needs the same treatment.  The gpio chip is declared
.can_sleep = false, so ->get, ->set and ->get_direction may be called from
atomic context, and none of those paths touch the gpio regmap at all:
they go through rp1_get_value(), rp1_set_value(), rp1_get_dir() and
rp1_set_dir(), which reach the rio registers via regmap_field_read() /
regmap_field_write(), so the same sleepable rt_spin_lock applies.

Patch 2 replaces the open-coded dt_free_map callback with the core
pinctrl_utils_free_map() helper.  The local copy only frees config
arrays of CONFIGS_PIN maps, but the driver may also produce CONFIGS_GROUP
maps through the generic pinconf DT parser; their config arrays would be
leaked.  The core helper handles both types and removes the duplicate
code.

The RT bug was reproduced on a Raspberry Pi 5 with a PREEMPT_RT kernel
by requesting an edge-triggered GPIO line from userspace.  A full read
of the pinctrl debugfs "pins" file (all 54 pins) produces no warnings.

This patch was initially drafted with AI assistance and has been
reviewed and modified by me.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
Changes in v4:
- Patch 1 also switches the pads regmap to a raw spinlock, so all three
  regmaps (GPIO, RIO and pads) are now converted.

Changes in v3:
- Patch 1: also switch the rio regmap to a raw spinlock, as Andrea della
  Porta pointed out: the non-sleeping gpio callbacks read and write the
  rio registers, not the gpio ones.  The subject and the commit message
  were updated accordingly, and the commit message now states explicitly
  why the pads regmap is left unchanged.
- Patch 2: unchanged since v2.

Changes in v2:
- Patch 1: unchanged since v1.
- Patch 2: add the missing Fixes tag, which the automated Sashiko
  review flagged as a low severity issue:
  https://sashiko.dev/#/patchset/20261126035420.1836760-1-wangxiaolei01@kaihong.com?part=2
  The CONFIGS_GROUP config arrays are allocated by the generic pinconf
  DT parser, so the leak dates back to the commit that introduced this
  driver's open-coded dt_free_map callback.  No other change.

Link to v1: https://lore.kernel.org/all/20261126035420.1836760-1-wangxiaolei01@kaihong.com/


Xiaolei Wang (2):
  pinctrl: rp1: use raw spinlocks for the GPIO, RIO and pads regmaps
  pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup

 drivers/pinctrl/pinctrl-rp1.c | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

-- 
2.34.1

