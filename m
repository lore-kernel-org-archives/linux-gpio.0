Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957176;
	b=FbRuctWa9Wbhftp5HDMKsitIQqAJ/v3uAYJJi/kjyZ6VahYh3nINwYeMq3hiZi48GZ5E
	 eTCjb9FWqm5l04t1wXwIJi9ZWwmLepgcRJyQm1s69Lamnwi6vQRDNLipNbAvOw26x7FgK
	 DX+XqJg1Q8oy1Tb+aBDY2AHprI/qydB69X3hqqhEHl4h2LeltnBy1XPLhlCKoKwRBEYZM
	 PBC5Zgcj0nF3U3xTax8gA0gqX4a2lakPUQxjEf3UyVqsznjPTfLC3FThUsOs1oJ8JGk1R
	 GNdIvR/xfrFmDolQNzueaWsx33yCgdmRWemXlxHdgOZLCLpIq32sFE1yiDXNSkI0ccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
	b=ej1kSqLT28uSMt901/9OGck6RxRanOcsA/7C1f3cx7q8g2kTCZxpkLJs/1ZeUu1xyN6A
	 8LHvJBeB8mwP3z8xwtltn5PI4lSvWRml0Y0OPq6SsJq8Gd+APiSeUg6ok/vjzFBTWKV3u
	 kPI7tLvV3dUQPQhnRxqoeCPCjrJzPsfHIoCZgDakLUeIc5q3mOFHnlc2nyuXyllkEqZgo
	 Xn67B3oLV4dJ7nTmD1OGKarHFthVcWn359DoDZgX7/GsCjiKfddn982kASaZSeGmA6bxe
	 TXMzVr0aw3yogjYRAJaHy6n/+5VMI9DowkocdhgDyIvQyxPfJkYCr5bqNa3SOxoeu3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B65606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B65606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rexXke6f
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso170327a91.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957175; x=1797561975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=rexXke6f56TsOWlpoi7HsOH7Y5X1OtZApgMEW4G+SHwgdXYTfWlH3K/ch0qaF1bgYy
         HeJ7g+xTTZGdx0s357QGI8GvZFeljywAZHneNUG2TqTeuL/UrK/MXp5g8dIUS7XKV3Vb
         DCGUf/FRNAK9vwCyVnDTNCotHdrdEwXBrtH7xBfrhGTBmPXR4Xh6xy6desjudfuFF+sA
         Vy5/BULzv0s1i+Twc3xCJr+vzFxJ1wHoaQkrzeKllgvhEJOs0FSylacHyNMbARKhWECK
         V/tq6NLBwoXW7eRref06zIiC7cswe86twTCnWP73vDkcWrN0wNDHe/BxqUPctAJHxMzJ
         PhmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957175; x=1797561975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=VqGcO++mqvEixkQY4XSFMjUV8EwM8fuvM3y8OPUjq8nx0D0iWUeFm3yqyMhl1ldpap
         UIKiReXqgm3zmSbuCKcP20Y2CCudwzOuDwWmNwupz2bOo0nnxrUv7fhxYysIB6T76pwE
         MAak8NEWXy65GoxVVBdYkJx1ahgGeXifyvKhcc+4gSGEHdRsMV4sgJmMW+tFCb0AeojG
         DmylEeMAgenWvRejBlOSqm4293hycAyYOpT3s4xyTHqBUeaoYw+R41YID4vkDUiwdNhh
         6+wYybeFCl+/V/VZRL+aBsW63KTWob6XzLBGG1UlhveYd9CN0uZnor/zE/383zqmp2vk
         r7hw==
X-Forwarded-Encrypted: i=1; AL+hErE+0TBkt1Iwza40RNcyjDl9IMl3/rP3D7s8yqMttboAavxBOagktdgSrJ9PF2j6JnkTCeZdRnpW/xxi@vger.kernel.org
X-Gm-Message-State: AB4q+uE/u/YHIjbgm9YsQpTmvqhMRf+zCKpQI/O3t2oAKgqOZEpVpBDv
	UzGxksmjBb58TADjCiqqYN+leZMcrsuv96PhjucXHLPKLMncmVEFU9Rc
X-Gm-Gg: AZFdTZcpNEfaJKxgEmIkS4qND1xCLcixEkWfoqZM4HK5m6MOXg0UqgLBKIolF9XWc3V
	Fks3QkTLyclJuPEkWGTEeewSgCBGINsTJIyYoTB7hyjeuesm01cb0PWLi2RAnfELMO/6GtAS3Zx
	4B6Tm71e9YJOq2/PNcOgaMO5zPpmlWOCl7tQR/jiHZxVVB/4qprHNwukmE0/CSJvVRPrgyVQjWj
	FsSoO2bYuRCWfRQTdS2OwQIye9dIGGJ2AmsRqvy2QLcGZuEsVmJ+gnFajmSH2keT0Kdq1L5547c
	fzMYXESjaAoaiKM3Z8mP6BqIHhGZp06vZ1YlkzU7yLE1Ox3p9PgMnlIehk0jXCMOIIXcNZtWKBu
	zzX3hVzvx83XM838etndcawp9mAAs4knA0exQX+MUh/w1MnSIVz0pDBvW6irZ++uvW29AEfooPO
	wZAVKb8w0JR03IStZ8gn2S25RpApFDBro+i+pD5mB7IzJC6qe6i9U1SIr3jmf5wIk0VtfZcyOx8
	wvLLVohZzx0Y5kmJwbOcUxH17kMdamSAX1F6PxMu6x9LJH8A6cl/w6qT69rJgJEiXh3yefvH6Nw
	4e+ZAwMeizj2WDdjrUMGtsois/UG2X9p5QSyMDVGtlg=
X-Received: by 2002:a17:90b:4b8d:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b8ba7e989cmr972212a91.35.1796957174638;
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([195.86.215.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm822557a91.1.2026.12.10.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: stable@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 10:46:02 +0800
Message-ID: <20261211024602.514080-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Cc: <stable@vger.kernel.org> # v4.20+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Link: https://lore.kernel.org/all/20261210100914.417267-1-shanshanzhang711@gmail.com/
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

