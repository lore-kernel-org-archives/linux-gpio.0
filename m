Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112968;
	b=g3h08yTVUyK6qClJfL4anDoM95ZKtAtSg2qrzWGY+PAasYJyTdAmW/u94s10UCMBpdob
	 spiPQ7jkpEqNmhTLk9f8OpsgGohCFZQSOXa6WoPoJAlKz5c1+aMthJMChmjXjHjyeHiLf
	 MV4TLuTxl4XOF0LiVlacHV5n7n1KZoCcaHmRbHyaN5sIPglfVL0AkMxSUYiE5sbWrJ6FF
	 4DB0eUkK72U9TA30/UuVPU5ffDMiSkCzTbGxlrd4NB5kaGxhcKGj1dZs8TI7rgQkDFLx+
	 0RvN20A46V/BDDULZUJ/6M0eBHedMxXcxFpbp56dXIxsvUu3NxlthygLTkNyLpLMIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
	b=CrJgfFHeNOSNfUEjx4SHezmFe/xiHUoqFpE5AY+TgNaee03ycNq5WB5rwv7A9GoZLaeQ
	 33uDKLwbNHz/invP1cm/54XfpAcmtjzwPgok/75UB2rM19ew1XpgN3aAaAKR7aGz3iNqP
	 SxJODQan/Q2ODmeeLUmllodwc0Or6huuBVvxGgun3FWPu/Zap/U4Wl55Rpcy4SnwOZVMK
	 x47AUvJjwr/2a1blMgC+2XkfkEPNFfUSnaCWHUKPBg3Z1aQaxsiLCuEu3K96B/0bUbOn6
	 rW9TRIK2sFsQGl0DjvSwmBH+3trpT3zuo0aPd+kvh+TlANlOLNvDPSMQOduPSK0MJJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDDE606A32C
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDDE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so18701485e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 14:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112967; x=1797717767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=Pa+DnBGpg3lVMpgW5zMDaz41u50bIB8Y8rbF1brMf8jkzvjlT4YLkzjiBbjPc76aDA
         iSMyfJ2MlyJUyUwCiaNV5JHlDBszU3JI2eSNUFtzGL5PfXeaxs1oZx5X54nfb2aNzcCR
         80/1kzy111chQd9jznyUVqn1nxSDG/IO/BqD+38pWXnBit6Z+40ok8fu2L3pScPalUt3
         9iYJB9vKt8Y+sCTbEfIlv6qKh2HI75pTm+10R6Vwn0Sm9sCPGh/aVXR3Ee96A4fZqpAD
         OqW/0IEsIOIkr0WQJ4vQv01TLBx06j8orO5UUb6u2shUl8dqwKG+JplvIj2VAOmIAtDl
         nFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112967; x=1797717767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=2nkXFq/CNxCrwiy/JSxOHAUfkgRj1RvfOhTDIHv4ARjQ3QhqLcyuB/ZBhbqwwKDUxt
         f1sj+D14OA1xMFE/NYMwEmg9ZZwFhmQqW/UftJFderzl0RpZIJ21neDaMB+tmj99DsaQ
         1wRj2ufpg6EYFQn195WbF/G5H4ke64ocf+fbIU+GS/mmy6w1gXpSdmcIAUJsHcjgeBhQ
         KFaWnFz/LOIZz3CJvQ5Q4lZiKvW93C/B7CXTwPhzTDjNoNZXdEtnPu96K8UTew1Tsryy
         T2/hfOlcBRdC2K3Ve/b8BDPbH0t9h2DgrOTvqlidne3wh33chDE1VskpI8hPlCqhw7Vg
         WDyA==
X-Forwarded-Encrypted: i=1; AL+hErEyejhFo1Fb3zalSgPFGkJ5QrmdXJP70KHrlcAjN+2Y8+nzt85WLkiKEfhPHPhuHebMzk19jsj+O1gy@vger.kernel.org
X-Gm-Message-State: APuU4Z/O3/OUsEDF8lAwH2fWjGyvqlxGaJe3Ubh3LI7+tI8jNh07nE1I
	5Pd3paHRqzF1t4fuDBQCXMEJRujnGkaT96XtNVc9FdA6PI+J9fqkeOVC
X-Gm-Gg: AZFdTZdoMBYzzDBd1LW8qyTlOtm2FePtJrnCVEhMGLdU2hoG90DLnur1tsOKwujsfij
	DS6NeYcWipPGsZxjqbmchHRAkh+sg0qRCevAL2EQwdwySHOda9HAyyzvv6ygB5PyCp2ENuMkflu
	fCyS5Dp3lTUnldBMeoZc3+DMg9RobwtIeVVFqrmsoMY9sMjqwaIKEmty4QTE/iI1P4+yWBfzTxq
	uEgIzV/yw6YZfcjzNLAeqHaRV5XByCw6tK1kL1LFz2UR+HdnWD6cbWV7UsZjl+hC0y0q/uYVx4b
	pWQlvZ6zxZ9r4KU9frimuS52Eq0teFjrxlCa2mpW9WBSR9K0N5fzxOJz/GD5D+M4NtvdGSIwz7j
	7shufMbAXx0TfEbWBdrYaElUNKrF/Y5rWxyiRU8GkjL/B5IHuneUJk7j5h/zCiTIEJylDuIm7PL
	7mrk0BLTTJENnYtDbkHkG+9XEsI/gbhgNWiQG8oFNlkC7O4XzPKRatOMHjUsC9Z2c4fMOH36U7F
	FVl7m1mH4VLykU0GXpUByCOWfPxYX79cv00OpgZg44/VuoIBeZ39klh2i1gMClVvPh5llFEIxaZ
	vo2zwklw4GFyBQcUIEBAupuHKlOt887/rTqawK7e5EU3O0h/vA==
X-Received: by 2002:a05:600c:1989:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc3507fd98mr46240945e9.35.1797112966581;
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 07/16] HID: ft260: uart: enable flow control
Date: Sun, 13 Dec 2026 00:02:13 +0200
Message-ID: <20261212220222.26874-8-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The FT260 is a full-speed USB device. Interrupt transfers poll at 1 ms
with a 64-byte max packet size, so the theoretical UART payload ceiling
is about 60 kB/s (~600 kbaud in 8N1). The chip advertises baud rates
above 1M and small transfers can work there, but large transfers are not
reliable above 460800 baud without flow control.

Stop forcing FT260_UART_CFG_FLOW_CTRL_NONE after termios setup. Honor
CRTSCTS (RTS/CTS) and IXON/IXOFF (XON/XOFF) when configuring the UART.

Tested at 1500000 baud both directions against an FT2232H with XON/XOFF
and with RTS/CTS (~2.9 MB transfers, no data corruption).

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 7c3245a76b89..412efa4ca84b 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1860,8 +1860,12 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	if (termios->c_cflag & CRTSCTS)
 		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_RTS_CTS;
+	else if (termios->c_iflag & (IXON | IXOFF))
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_XON_XOFF;
 	else
-		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_OFF;
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
+
+	req.breaking = FT260_UART_CFG_BREAKING_NO;
 
 	ft260_dbg("configured termios: flow control: %d, baudrate: %d, ",
 		  req.flow_ctrl, baud);
@@ -1869,9 +1873,6 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 		  req.data_bit, req.parity,
 		  req.stop_bit, req.breaking);
 
-	req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
-	req.breaking = FT260_UART_CFG_BREAKING_NO;
-
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0)
 		hid_err(hdev, "failed to change termios: %d\n", ret);
-- 
2.43.0

