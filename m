Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871131;
	b=ch3CRsecQCP+EKDqRp1hgv7Q6SPYJheJdMDTCeu+wZQWl2ux42FPBZNaRG9ESwLsvdIh
	 3c5cxX9b+w/V7TFsY0RNNDQTg/DrCpiu3R0L/v3XoaOQUrNHJ2FLYA2alJkf2PHX10dgH
	 v1yuCmROks0qUpJPKjM4t+L80cHSeBMavd2U7gI/x++2ZIrw2/2vpHc16aga3wtZKdyrv
	 GNAKOr+IFHbUrjf7nvWdF7mvI3YjwhXxb+ROyoJ+rlnwLTKrH1tU7BCUjY8duyEETDCNt
	 zZNeGleu0+qbJh1m4WvWINfhk17hsWdXjSYX1lxmhrVWXCGSv/aZoljutxq4dlwXZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
	b=KMYjjXoi/CRWXF5alqzVbDvx0BJ4Q4Vb31mukOIvH2qZS3qv0NbnKlSgX1VhepXQ3W+B
	 JhdYUFRl7uCmfehpjiFw38jPS8vO40JMyqDz1MNpcFvVJiYU07dbD3rIBGmQmO3sN4hsU
	 0Tm6O6fVIkLQdK/FUFEQiO78Nep09eRrbBBc+SPTVAMcRXNTxJPzpvbF9zf7KBF2ZSKvg
	 hWP2kQbtGdWnTMD1L+BG6XoxRLYy3F8exJKoDfsM3uB4o0CldNP6/eKLrD0gZ2JTYrlMh
	 XrA70sunRKHk+MOdOcNwPpjpoeJyqZUZWgXgJupiWf8wojTO/E7u/2VFybcF7TPmLFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A584A606A323
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 02:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A584A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so310068a91.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 18:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871130; x=1797475930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=kewoKh5UviC8s61smwQC7W6T3zRBO8ihFnzOmY1aPjD1q9sCc6uGQjFc+lZqdBeBeB
         hgpKla/gHh2xGm8kbF/G0rHHS+WfydYHxIrjb4NzkBnI5IpPfQsZe0pTV4DoAiz9qxBc
         BP7vCF/ncVXY6bVbvE5KHvpe130C01jsOsktu8L3Vvq/tOGbKg9rxJaPdWZIzvMH1wFP
         Eq9F4XvggmrTC4dJJnp5HR4hikS/OAO4eVncnbwX3nhjrJWDEECGoua8aVgAZQNnOA3x
         Ku3aGHJ3MKVQrR1I1w6myzywiDU6M1O8qJT1yLi8IRWSCcrywq2mgzoWCjYaMaLFe1F+
         Y10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871130; x=1797475930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=xUv2hB7HaoQNNNewEAd8EVyKGNevDCnRVKVZu0hi1AOm5LRZxr4555ITy68NFqecC7
         E6xXj4voAVHLdVZQt610nKnGWtkpDEI8MI8HCXMlNIoHFriho0vRQAFTCSsxmOD6Lnnq
         CwOVUkSldo+Xep65uOQaRMTiEmH4HMDJ68t14qWY45oXT2AOyXil6dCIcddJRsJJ7cbk
         Vo+GPA3hU4F84uuske4xU8lGxNP581VN4903GkWSWdO9YlHRC1FiXzFtZkbM0fqTPG0S
         +tda8/5dNgqFRmlN8a957+FPlTinqjouBYEaigr2K57hAqjnd8JxjPIYrC5y/zfBm8kz
         /0Ag==
X-Gm-Message-State: AB4q+uHRT4niJoEvBMA6nm5GX+k//N1Si63gMNWHOYmDJ/fs4mlgQAZq
	gUVgcPk/BjNvZT/0O57bIX8UEY3EdwzcrrxTzLRZx4JTeaQL0coUenM8
X-Gm-Gg: AZFdTZcBkuR5XtX4E+7Jv2vLMVea+EzYwcOKLaWlnactscXFsYTrsdBahndRk1Mys/a
	LfZEu62KmN2bibPsuWwN4REFXwUdV9Q3JsTMR0p3nW6ApLGD11WjpV2YMFdpvMctkuKnExtLc6c
	IVtFWeRbuA/i0jzVUSs2MBZ7ZZJml4NrxjGzjG/Gpj5YwJQ2/7PXkoUERo0yxLgZVauBq/8Tqwv
	A59igS8yV5dapDcN879rW+w8dcfGKnYCBYtfNAXIxd4zCiYEOqrihOYI7/ZQ47UYqW+d5ELhnFi
	v7GAd40fIPUwOBpUIOQcsDppFHTI5mF/OpIklRIw8zPu7UVUpGjAc6gbDIIibjFmF99TbNxIfHP
	nHQjHNkL96eZ3Vm9MhQILyKR/f0F+SRUIq9e1IvFwiNBb13/PnEsEb3reXzFIQ82IiMs+ViTYXw
	fdPD3TfnKfHuwFkD+002sQOpR3fNrTjKQP356E3CsuxoXRQa9Jf/JgrTfeqxKow2HrXo79pjiWU
	j5LxTWCMkX6HQrKCQnd3mlDzgl/n82JK6ecdvnw4kAI/38IqHpQCOki80OKp6G7m9xVuqkvbD71
	BqcQ9bUR00/22Ycg9SpnFoPR8mZTn1qwezdAQA==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr5145407a91.66.1796871129924;
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm666268a91.4.2026.12.09.18.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
From: l1za0.sec@gmail.com
To: Bartosz Golaszewski <brgl@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Thu, 10 Dec 2026 10:51:31 +0800
Message-Id: <20261210025131.3401706-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race 
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 5d53bfcdf726..1146198415f8 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2535,6 +2535,7 @@ static int lineinfo_changed_notify(struct notifier_block *nb,
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 
-- 
2.43.0
