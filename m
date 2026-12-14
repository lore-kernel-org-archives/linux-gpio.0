Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289405;
	b=n5CRgQDwsUftJ63IsKR6p81pyKwpziDlVqKqG90aYzy82GMkh/iRB49ZwOieWudVg5c3
	 ts5gyCUVOjYtk8w672eWHhBmJuAoFu1VWmW4v7BhEOPqwYl8KGmkvLVG3m17RNUkbop5F
	 VxEsVCUuPpeOKTAUaMbwtKxntXER99fthpFFR0Q7SW0IfD9xUOaHmuWhFgecdDNP4LKkl
	 xujbFqLT9+YvDNaY1338/KbqM06q2uAzZx7hWODopbYx/Iwz42ep2iGk1pzjs6C/TRSYM
	 2Y2xNZ2ail4g8VjgEAbkjZtdaVwNs3ix6MYdW8DhbVMumAadpx94art7TgeO/BZfqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=;
	b=paNWEtGX+hom4Qd4NBQlxWE5Lb727fdTfPV7RNFHZtyOwQTrbyw4Ebq6/h7Wgq79NZtg
	 rhQFQFHnLlRpdffwew8UfZJFAHFQUCXGr6g74mMMx+Tih3XYHrj2vkHPIhxsjz6F2oZjM
	 iiTZzoLd8DZAqtrPa2NHp95ReEwOibgzdZ18ZPsR3bLqfTlhvaWJvMY/KZgfx+jU1dW4e
	 N+LJeHnc0B1/PJiIxuujqyttImm8b8Ay8A0amP8qViLRAv8eHD7cchS7og5OwJ/NjvNWh
	 CgKmwmpAXX1iHdIHRa7Z5RpwSrRUEXc+uYU3o/wPprThVBQXkVdtKzshQV5Nm7qihnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIKkAope;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B1E606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 23:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIKkAope
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so39654a91.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289404; x=1797894204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=;
        b=uIKkAopei2pKFCANU9LNwtGWLKe9VJRegIjHh4sLMSVM0hCmRoM1w6MYq5uRzyjcsh
         yuk+MoHKGbo7He3lP1uw01vrov0uVk9P/5cSYldNdUybj8BybI0eQiXuTpbwYGTlnWMH
         fxWpr2xJJEbtPy1Y6TY0MG7PfrVIYXk6vRtzimxgi9xa3NglC8Ce3U8rRtPHxjCvGSEU
         Dqk959qGiXNe0h99LuKSl6T2N0ZeO2C1Oxflv5BkraxITidEfhzN10zon3NrGbqE5CRV
         jctUWxtCjUd7K7An+0CyxsTPtb9tdYBT7MtM+Sqz6xHV1GjzRFjlH/R6BOssZSuhoKaP
         C8Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289404; x=1797894204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=;
        b=Uc2s3id6WjjxiwamV3TwyVh1AAUVQ+2N0hrG4OBlN5DbAPI43FPcetYgm/WSUqDMVs
         rR5sVab75JHC5E/33/W43va/zDwMBsHdU6QIzkv+YFVTc+K6P1BNJeyz+0FjDBHXQ8MV
         z4NCmhBWNbQJATrztOs8WtaTwqIIJUc8mHWpiyE2tp46gtdQx4BqQHgHjzgRSJmI8aNN
         TdF+hik8GZgfqKdUCPcgrT7ZZltPRXuhYk0rn6cwPGPVSOIBUVEbNoyg302lymp8di8Q
         DI59+7y1vstTmOynd3fqMeej2mbG1Pk2lVJ9VFvwKb73VOQaRBzud3rbo+UXclavg7uI
         GKmA==
X-Forwarded-Encrypted: i=1; AL+hErGQ3XR4iYlnM/rHFT4XOO7aSR0oc/bJdf30NmFlL0vsUu73YRXVPUXx2hc7WQNYD7eGTAKM5J7owqMk@vger.kernel.org
X-Gm-Message-State: AB4q+uH7cpXE4VF4PdHwdYnwuNEUeJePIz2WUgdYQauqCRS5Wg/fsSEa
	baJ/XjWpmOOuuhYyRVoL8lCmQHk8xagsfaqBH2HPaj4w/V6WK8Uyw4f8
X-Gm-Gg: AZFdTZcg3o/+jxZSe5TPfvk3dX1jMHeCsAZqnMcXDot0syXBeHoplu3u28P41OdVzMP
	1mNSL9+NT+Q9AqI4XeOj37/xyCW3U3rAQz92eVkSxSsDiBrzFsZ/7Si8ko8RfRgsqA6Baj+6Wtg
	LxXvpcU38ywgNXeP++x3RgXajtmShvLuPrOlHaCEoijCWeaiOUUld9y780gkzs7CqkDj8B9A3zo
	+mKVA99khg3BoFeAt1Y/33vh6v6DAUPpDVsZYJylt+XnO+c0EY3wPsN3jIgSL0uUAUdBvmENaPN
	EvSEp++mJI7slh5OyR9qOaS0SWkmOhdt4WmHn9voKrnbXWqIR8xj/j7MYWwSVqHqUJWAwIVC5bk
	nZ3JIyRRiVeGZ2t8rL1dkgUPbHQ+fjGA1dbfVURCgpOFTehXvbz/v3RdG9hKIHqVhTZadC/hWCI
	guNOwNbVS/59dLYhuTAdTBQqC8N6gyK1+K0yjxUpurC3OuBcFuwlhXFNayzujENweIhe1NoPDGE
	iPKG7NgblVuGF44aQGzbpivGvr/ctMLfjsXzfRtbR2LR717XQBBdPvUKi0Rdd07LHH0sQbCE03j
	LKRFIdoHIXZNEnaewPGzOrFMgv4MkdYqQUVbX63XhdyyOb3FbA46gjQZiL/5UZQXjjwJssRDQx/
	QqIa+V44DrFtcxdh5jQ3sdrphnla6/7zM/jPVAsRrbYaQGTlkCXO+uJP0fOq4kU0fCH+byv/Cgk
	Q0Kc5x5SonCIsP7Xf5jVFYd24LbHQ7/QaZn2Gc0aFoyrmzGwOn9XUd7+5+zMSb
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr414725a91.54.1797289404191;
        Mon, 14 Dec 2026 15:03:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:23 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
Date: Mon, 14 Dec 2026 15:03:19 -0800
Message-ID: <20261214230321.327865-1-rosenp@gmail.com>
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

Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
callbacks. They read the driver data, which is the struct mvebu_pinctrl,
not the soc info. On the usual 32-bit split this makes nregs negative,
so the MPP registers have never been saved or restored.

Patch 2 moves the callbacks to the noirq phase, as was done for Armada
37xx. Today the pins are still muxed as reset left them when
resume_device_irqs() unmasks the GPIO interrupts. This came up in
review of a gpio-mvebu patch that moves its line configuration restore
to the noirq phase [1].

Compile-tested on arm (multi_v7, W=1, with and without CONFIG_PM_SLEEP).
Not tested on hardware.

[1] https://lore.kernel.org/linux-gpio/20261214221310.98932-1-rosenp@gmail.com/

Rosen Penev (2):
  pinctrl: armada-xp: fix the soc info lookup in suspend/resume
  pinctrl: armada-xp: restore the MPP configuration in the noirq phase

 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 25 +++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

-- 
2.56.1

