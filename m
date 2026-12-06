Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584927;
	b=k7cPliIdCp9/JyHH+/dWsE/yUhoI6KhLVFljWTwC5088YQ9XhaSMnb2mSTrzxan/C2Ys
	 VjhqFZPjDbjGNZLuTXf43RtCIQPWRhBUQ/VM6NRgYD58it7ctQBIGQgBsauJ9lyVwge9Z
	 J2Dliy89kRnu3TtZlXHQ1ZuvGMbWd8+r++dcpo3lt8rS6KvuAWNvDT5t/ExBXT7vmUHRW
	 G1AL1UhiBK2VtrOU/jq6VDRClBsmSnx4kr5+CRV2sXRDJaLqpW/hljasNxYe7Zy/58k4+
	 DzQzrykzt/0uyN8l6NRliFuWGQ+ymUYB7cGBeq8xzdIcPl3laBI8VJrOwXrJBoh39ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
	b=ykm5gs7Y8P+hnZFc++/nm4RPG2NkZS4IvQDT8gRIXuzwLFIoRQtC9bwUyPvA5FiSc4gM
	 ICJK6GEo6fOl7YgQ5gHaW1KMr31lYT0BjbRq7AQFRwl5pE0DUFjJKVQRU45Qk0lKgRzJK
	 vC4hQEYpdhF/RHsVcrzZAUyKlMYm58y+3qR80rf2LD6BcCUtzYaguFn6uEbztJTjWsqXr
	 kQ0yN3LmqVQAeaG8cxZV4fhhKrbpe0y1VjE2Wt6KqPym9PA6hoYwNVKFVrzlRc1SbwRSm
	 A2WVQApdISfKwsqwKVpJU2JZ4Xqc5g/W1HKWJ2/4BTiIRbXE0li9eobgvO4SulBWrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TBLw/t9o";
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494AA606A32F
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 19:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBLw/t9o
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so24095251fa.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584925; x=1797189725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=TBLw/t9oeFIRberi4CLI3VnlFCxru/4skVdgICDmIo+CFKA0EUCkdN7CSyxpe6VZlc
         ALpyiGLx6A3/443SRALUowzYuVYL4U6i8RreQlUgvrqbl4Q9MvxvrgrAajztRVXF5plI
         PDXxN3fbSx6cWCEUKzzUjlnOJ5+FnOIy2ygIACfA7d2CHtOdpNOBV04DYEXimK1Wn9mL
         wUsoi84jgqinSAvzWdFD7+34/P3sfdYU4YbVRuPuidG6sH7xo7bKigJTh7yfXMfMk6kS
         Y3MNzo8TtzpMPgOokDS6TWqfVIntXaiLf4Xy5VINJOnPMWsyoPM41LUpTXT39Xgug49N
         GiOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584925; x=1797189725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=uKLFMdgCGkQ8K1aHuaCXfVGL3je69i3Yb9/jmRISppA4jrgv9MZfXbHgQck33QKbo/
         WQ1OCiBn2qRHXfmRPV/wj4vdhoBKFX7tMpEXFn0HLfE3iYL6GDweAVum7HNolMAPSIGt
         1qQohJQbRvkQ8ZwJsfimG0nsKcDzLTE7CnwI1n2QpO4GX6dQ+vl0HAfAUoLyJ1gZJIou
         8TXrwDgwEbnOMdHTQaFTJq+taEggiFF9ik88lrKGCBKEV7usNo0eeA0jmFR9NinF6Yht
         XY3n0XSmFAG0iWV6Qr2R2s9GUCpIXFZqIg7KTlwzJtkWw7FxxcXU0xsLs5DrmgAr8qxs
         uyBg==
X-Gm-Message-State: AB4q+uHtJ+iWBhHDsCfYzrYJWg5SnzXvK4Hfq3YLV56q1I+RsU2nY1kF
	ks9EecLW2JcqP+fIOsftTxRKTvSmBOz8dbVihMClhZPwmWfrMAbkFoQA
X-Gm-Gg: AZFdTZfxHMg4qjQjxEGXoxwXamD4WE+QmispcxFFAdGDdw/YBo5deliJI0Q+okMENOW
	/SD++Scpvbk8zzpVKHxacc2LuBaYsmaw4ochrvZRHnZqwOfhsO4l+zRUEE0VsiAGA2KLL/UIRB0
	nf2h/Nw+3gnZ1w4veQ+gtdRQ8L3VHHfLxWcSPhpVWRfttv/LqMaNyEG2B094R9pIsNDdDOhXP/s
	nbH7nR4wNOih3kXIm0Vq7nQmn8Iv125lkD2Rpu9EVkOyZMG8HdrBeI5GpYJt+GgLGVu6zMQzJsc
	gXt0aoFQvGXkz2Tn+w1hzfyNMhFJOhRbmdTb/UgH0np0jycfPpbHoM6dIFGHmKJNRh1EaScPFTs
	+UAtxubwgtpCYAJp7kHDiZnXZK33VyU39+jq3/Tyl5JaaOrjZWOMBZ7kWtTTfEXbSSCYaa1xJXN
	CVgk/Fwbf9aDo2uv/WWI2LXIr9qiB5m+oGtVmGGMnHwtq5uSB5C9eHt0+kS3XakqD+nGE+OFL4U
	HicTW9QdJVVBCjR8Jawf+aNOjoLUMzsdXP4bLZ76AAYOIY6/7cW5zUWxswoz8bZBfdmaJTQye1G
	9MeREJeWquQfIK4y7GXRJbwLWbnVYBuUONw2NIjFLcneLB8xSnTgT3Sa0rK7lyagRL8+57VWwg5
	htg==
X-Received: by 2002:a2e:ae1a:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3b025082880mr3243971fa.15.1796584925190;
        Sun, 06 Dec 2026 11:22:05 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037d8608sm29446781fa.30.2026.12.06.11.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:22:03 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Sun,  6 Dec 2026 21:22:01 +0200
Message-ID: <20261206192201.389134-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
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

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 include/linux/gpio/driver.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 4077dc678cae..dd5a8b9bd3dd 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -556,7 +556,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**
-- 
2.47.3

