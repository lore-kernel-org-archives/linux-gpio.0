Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998483;
	b=05aLQVclDw3qrCwNbgivHtkoUn3TedOLvAC0j4chR6eRbU4dvwulkHp3o99CwYWsgLNx
	 pDvxZxSj3U+0UfLMuFm0Ub8XCv9lOeVq/PU/E8YjjDD/22Ut+5ZW+2c7mhkS3533z40eM
	 PT3kr8ibf+GyZweMoHKV3VvLBkLRE2N84VU+OLa3/1WGuvlUhFc5vbU45/CYr/Dm1vdN2
	 niAVK6P8LvHIknJnrtqTEKus2t7XaBiXZYPUZlnI4qVf9FzeMrfqszWgBEcxs/6RtqXSg
	 ODpZFP9jP/pAP3A+ow4Q7m1RZUXIFG97APToVgCtn/FhDsp71eC6F7E2Oj7f3cfDA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9ad8LJM2dnOCxwXsVVgh9D4UiJxZaaBspo1LVIyOjBk=;
	b=uk5hy2te67baqAU2H9xHGM9L1q3RC5W+IslTvJ0Y5liN8+jLXXjWWnDX2HcUf8jskMQ6
	 t7PtXmMtjpgo3Im26TlSJJ+Odywf+lklH14g0H+Qtj9OAX8xHpd+8qgWHQwYLxT7K4nvA
	 LVU8XwZadIIm1r1evP3Ak+0y++xQBQzhGD+Wq77bHoQHH4fPXOsXdAdPAudi5MPAeqUYD
	 l65TIPWpTtQWh3OesHYN8x6AX0+RkMNyjrytxsrADaUYPoaYH1MB86I5LJjezBGwuKorD
	 g6NUULs5c84ilno6unNaIk9YEIlJ9pSYeryoBnmuMOcnQlUXIfo1HSzZrmFQll8AjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9RZQxEn;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDAD606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9RZQxEn
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso441210a91.3
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 16:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998482; x=1796603282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ad8LJM2dnOCxwXsVVgh9D4UiJxZaaBspo1LVIyOjBk=;
        b=C9RZQxEn9eunh5OJBAiJITloYc53scIkhJUS5AZG/RhuwjGn4LDcf9q2kD9EVEWfAw
         exdIfM92Ryh2XQGmum5isJ69gyLx7lRkDpRT9ItaAXvsnn1Eqe1p0GqkF+eWHwJ/eZiH
         BBGGRUNrcKqeS4oP9fR7AzUHBkdtl6DPD1s3/YSW3itla7+FPlkZG21Hid5bUF3SifpT
         G12gjRNCRoBYGECgRReCmg/xOyl4enCLGYWiw1Zj/C7RzPYJsQAQL9ZaM+KfImLh9xJE
         hWxvwhLOYVVHlzGG0xZBd2Ma2AuK3u0kcXRanN1gu4G01uiMSjyA/eIO/z7D4ZyjIT6s
         pbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998482; x=1796603282;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ad8LJM2dnOCxwXsVVgh9D4UiJxZaaBspo1LVIyOjBk=;
        b=GLrjcqhQI4ztnt9E4Y8wk8I6u1OwpWKPA3YVqMX07nfuiHWyqUSkEtrArp3wTG994+
         wooCymWUCOUU/RU+JWWC43OMZqZ2o+/bSjErrJqamsVQ/8C6Wv67bgGBAavw9BitG1r0
         D+2+MO7ZMBi2lexKIbfMWQRp9jDUO9cMWIcIDDy75CgQmpiE/lfzKxb1FoSv2FDdvRSy
         rlHM7pLaMdkZbdbb+A+exzq623moxiDz3ZYk+39TZV45WxIakDi6uYao8doGOK9c7Leo
         JHPjnVLQ8/bG6yZ357gfCLSXUgyfNTm5ous5w7KQW2n/s10x6fKcDzGmMhE3gXlADMtL
         k0ZA==
X-Gm-Message-State: APuU4Z81cZyvHVN/iGellCZ7suBbcUjdDGirmD1ZWhASZ5sBRiwnATu1
	YiODiqLiWiDxEKlw1SlNB2Jl5H9soWlrbBhR8FPOllLPViDxo+FtQAmy
X-Gm-Gg: AZFdTZdW5qB0IXGbVIzqG+FQ48DKkxtHr+u0suEt331cxZNghnP4oMQFr8E5MUdiv4A
	eb159FTSSmJ2wsoahVyFsVz9Nvz5nvRFb0eR5Fr9EBRT98wdb9PXuII9ssj3ZQMe3N+JF8TFQqS
	axI1c5PLj+F1TEHeeSJguvaMHmYu/RfrIRyW3cCm1bE30SjW2J3rAq+7oyMuC1NufHh+x2zSopf
	4711ba29Ia1hVoS91CUUdsHX0FH4JamxmHefA7MFSC2l5/3QB5TUK0qgEehm9/3ge1m9yrln1yc
	XNw0rVG3/RXxiAKFLFWXU5yFtsHTBChGnVnHhBzjBO3oidoVMo1qLUnwQWz2rF94SXVvKXN1L1z
	JcwUmerXTS6vnXz3orZoA0zv08YWRJajHagVTcgIY8tqAdVFq2tZK4aIw+U/d5qOpofogJXw7RO
	2VwYphMpvzX/hG017k1PW1teO3Zj7NtGq6L6GdQFyvga9n6i2tZAiGD3xoSdeRZ8JyZ7GHkH5yd
	SjAWnVjuFWO5n/gUY9/HwOHdUpq15N34ySF39VPV2sXipxicchjJSt2kMZ6tefNd8+SUNqETJor
	ECbQCxxNv2Z/mQhuxa5CQPe6b6x3zZeIjJg=
X-Received: by 2002:a17:90b:3d92:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b41c9b2de6mr28453497a91.64.1795998482296;
        Sun, 29 Nov 2026 16:28:02 -0800 (PST)
Received: from [192.168.45.62] ([218.48.198.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm55868265a91.8.2026.11.29.16.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:28:01 -0800 (PST)
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Date: Mon, 30 Nov 2026 09:27:47 +0900
Subject: [PATCH v2] gpio: avoid undersized array bitmap in get fastpath
To: Linus Walleij <linusw@kernel.org>,
    Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
    linux-kernel@vger.kernel.org
Message-ID: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

The array get fast path passes the caller's value bitmap directly to
get_multiple(). The bitmap is sized for the requested array, but
providers such as gpio-sim process it for the entire chip. With a
128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
bitmap_replace() reads and writes two words when the caller has
allocated only one. The second word is accessed even though its mask
is zero.

Use the existing per-chip path when the chip needs more bitmap words
than the caller provides. That path uses a chip-sized temporary bitmap
and copies only the requested values back.

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
Changes in v2:
- Regenerate against gpio/for-next after the public v1 diff arrived with
  a wrapped hunk header; omit the long header context. Code is unchanged.

Link to v1: https://lore-kernel.gnuweeb.org/linux-gpio/nh-fc54eb6a-a671-409c-bf5d-51ad5828438e@google.com/

The arm64 QEMU/KVM KASAN comparison of the original code and this
one-line change used gpio-virtuser with a 128-line gpio-sim chip and a
one-line array. The original kernel reported an 8-byte out-of-bounds
read and write; the changed kernel completed the read without a KASAN
report. A 64-line control case had no KASAN report on either kernel.
These are preserved v1 kernel images; the v2 base was not rebuilt.
No physical GPIO chip was tested.

 drivers/gpio/gpiolib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index c09342fc5..5ff53c2a8 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3560,6 +3560,7 @@
 	 */
 	if (array_info && array_info->desc == desc_array &&
 	    array_size <= array_info->size &&
+	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
 	    (void *)array_info == desc_array + array_info->size) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
-- 
2.55.0

