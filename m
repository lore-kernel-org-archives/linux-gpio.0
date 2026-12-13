Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143821;
	b=S+bDmVZhFrMPGmActqAKVbPY4PzR0s7E1VJj3w4ocKohqlljJCjhu10WF8rQS7hKcjzM
	 m3Y29W8La8U+sHEuJh07goeu5p4hV8rpD6FSzvcC1FsGkNr0ftx6Yd8IKLjQ55aib7LSe
	 Y0CubCVru7/ZWLFgcJkqVA55YKwK+UdsUwB2pWPNnoTQgcMbHapzkxf0ecXmiSGLYiuIC
	 45+p4xaC5hO/wy1e8PsBhQlGhpZSuvpfsnIbQMAqFVVFY0UC6S/7EWJsNDNlVHG22cn/a
	 XkbcrX4HQ1cylmWO3BSKaGpV/JSd+dHgm4D/Zcn2l9wGQ9xItzxmiecw0lrDK2EeLUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
	b=JyxyPPiVLzUWcl09Y0Va+zfbQYbQkyg7m+NokeSW8I+aaQWRYa29WJp4hiHb4aubsWlG
	 VyNhVbJelP5Ul0ukGpGDo1CMEkyI0kWlUezmHF8Szgl73KUZR3F5I2xwIxGGNk+EiWcKP
	 aqg3eBcZIHPdS9DLalpoT6W9CGwtEb96v3UowNkF2MeVaZZH2JkFSw1KOcu3LAkjKXTZi
	 jfEZruWli+hKYNvKPj+1zihiv1eDuH+F7PVPkCXL/fdC3DyUrjEKjmAQqQfVP9h3KrO4V
	 NbxYoxk+NC0uHSVivlQ0F8LZEAUjVM0qR1DpcviNB69OVjs6cDvQL4iujkKRc4Gpd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll5NEYfq;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10CD606A329
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll5NEYfq
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-847ac7ccd85so2049806a34.3
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143819; x=1797748619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=Ll5NEYfqtv14tbM4X0dPsEMbqwgejLvgPNs+5NcqFXahKaQ8ahc44nu7hphPDVNQyI
         YjkJjx3SwQdsYxXaAi2MalQpIpjNwtPOfPHXTIj6htPVqb3KkNotNtHRzCu5wI0VMtxF
         8GSQrpIx4kKOALp7LelP1Ynt+3f4SorVC9NSS1/J82RZmNdUPD42qg6HGXR3WI9/NogT
         K7FEAHeeh9flelq2yxY5fBzCqYGsx7v4ULZNg5gRuytNCCLPpfYOYdcuaPMxP2EzsgjS
         tSMWf+rpRJg3wh92o/ciAMS+2/L62kOHdY1mmcctZhUVJNsKfTRff46HomCobNRh5hM6
         HHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143819; x=1797748619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=l1d8S9aJcEg+oXCgH1E67+URlBHRyTxo14/FCph1CFWlyptDpKp53k5e5mtE/ekO4h
         HUTGAfl3FY3uEAZ+MeWG03ik5xyQ5XB8BXluGI+0dFUTfGKP5qhSvTYfbtMjFK4dhmum
         KX09tb2lPdm1QV2zlXKNlaTvAkElj3Es6tDaw+a20uo71ud5OCZbyfwY5i/pYmnjAN9A
         7KmBGxnuGTgoXFDncxZBQciigMpRfOnM39r/gR1nPBsg/Uk/XVk1MR+BhWUmBzJafcnG
         BxTCvdi0ZHTPRyzYVwbQdOr6I9+7Nl+RXCJFvfV8lAd+NW0+Xk/feXEN0FbNZk96YUnM
         vcog==
X-Gm-Message-State: APuU4Z/ErlMpSzDOsN18FKycuijTBrXgB06MPjCE8h4QmmEUiz2JJupU
	lVnrnoZrlKL465XZC9dVOIXVdIwvA8Z0TN2+E+eXtKxjNNYwnlk9lpj9qXVYQA==
X-Gm-Gg: AZFdTZcmCASgDSWLu3WWUrXRibebRKfdZZbqQK9YeNEx3YBxB/sFeX8IZJdvCN6dfJ/
	TCz8B5LTe2RxHprYkukx1zTkblErM99hVW9ethYbMFDA6xZlHbcT82S05l4xz2caayLwiqpvDP0
	IXFIKAoQ9J3FTcI648MWhnLUoAwyMMBFIB/qTWU3kSy317C4DEef/DtivU+n0g+KygoOEteD+ft
	IH4zUYrhEehYIIT4aQ82fYsHcCdXTmSMlBdkafM1btkXE+0/rxWXC9qYU4Ldn2vhbuEPmD7sf67
	n7fOYMAJO86CkYgU9QXg2fs6vxMgqjKBWoSI0zJGcxgLvDgkplBM6X1/9QAsyW5KnoAdKmtytf4
	QreB2q7jrhrh/J+Qg/P01F0YS6xv/mYhlFzMONe6eBpaFTG7w0ErZ3nZYfxCDkl9NSDJuOCGQqJ
	s2B28GuCro/s5maZBV9ILPD07nkc+2CaOnjvg8fL5TXVXF3NPO+lkobIJ2ByEfbflii+vto3eUl
	OYi7WxMbrMcIX7NNGLNgvGnPMms3tAVuuhJyyiyapyZma5HQYTqAPwiggVO9ngNnyUd8TYsNXIG
	ZZYbmIW4LanktfRH1kd3A1jhAYtg4EKsfDv5aemfh8YVb84QjY/YHWY38DmtMiwAqvhVgTfxDwg
	eOJWPXE+/2tTIxEBd6GP2Wo06R6WWthF/Xz9RRLN7DrF+Nb3XBgp0YZ2nsdBTb/u8CM0=
X-Received: by 2002:a05:6830:2e06:b0:862:af57:78e with SMTP id 46e09a7af769-8646f6ba105mr5680252a34.6.1797143819367;
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm2982611a34.17.2026.12.12.22.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
Date: Sun, 13 Dec 2026 06:36:56 +0000
Message-ID: <20261213063656.1523948-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Compile-tested only (W=1). QEMU has no virtio-gpio device of its own, and
with vhost-user-gpio the backend gets the rings only at DRIVER_OK, after
this window. The same problem in virtio-rng and 9p crashed the guest when
a test-only QEMU change sent a used notification before DRIVER_OK.

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
-- 
2.56.1

