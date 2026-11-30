Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020219;
	b=xjuao3I4RiI9P52Y76CarDdHh1UwjYVDGIEMsqT8ZhB88DGuzBIsj0ZTBoJ1uCMdo0tf
	 GGsPuTyw2qhf2H7v35UQOmzPIJi1sPji9s6yLtvY4jmrGFplJO2hBzmwGHr0AsAl36M7c
	 SEuaNsr8gm3smA6iudTOu/Asp+XNRjSWOuTYyIGD2R5Adv2hXSJap0x8JoFjeV35VphY9
	 JsNPIpOmkqOvj4bGpqQZsvx9df1M9LdXxDNoP0RtN2ZmsLoeBwL+6bW7GXU0NL8QJ8338
	 Mcmt/B+HJCH5XSIMb+8NOI5bJRkyYVcgTL1BgfvAJYge0RHdi3HQMcmpMw0bbNlN9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mbRCQ4hTY+Kjiy4fRUKanEk/yMd17FKToOUXq2lP1kU=;
	b=F00JUouSozHy337Lla9jwtSjfAihdtM6djJpj7fJhiTQSl9TBmVixTKKriIOwrJYc9LD
	 NW8S8z1I+7v0ZBlhwqX4h7KzQQqiidxT5m0nP0dDSpY9/rhMw3SZdVdVY6Q18D/PrKedG
	 ri5naK90qYOF62OkjC0UwVMQQC275E7l1Oujc1UiY61LHoD1EI0DMxZ/9CmFV8y894kCB
	 5Uzgi3a8cPZd/hVDA6mRQ4BiYEJRhwCTbKpOkAoaKxAvxfSssRBdwrIVRmND7tlBp+GAj
	 sswqAWCFWUFb2kY9nEdJUhjLG5ZNR+EISbUBmdyRnCgK4P13aE9pPY5RkHvb01/ZZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNpubllM;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DCF606A68B
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DCF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNpubllM
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7321401b3a.2
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 22:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020217; x=1796625017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbRCQ4hTY+Kjiy4fRUKanEk/yMd17FKToOUXq2lP1kU=;
        b=WNpubllMeVc/lPZYm2/mjXdPRDSCJjRbI8Is7vxYrj3ZtObT6sLtOUAA74cxWbBeN1
         XUxAQvhLweABaXBhEV0vpNXL06u4AcX0MyBZDdKPef3UH32kBMK+BA+PLOCoJCyAIZSp
         1ibCpHcM2RRBKpoJ9Yx+u5lPZnPhmAQBNvEHbRp9U+T5MKLZ1X5GE+2eYduIp2iaIFlL
         UcJsfuack0itPmeCE0AvUvVVvJTRcWAygBjUmgrsRYpKO+EogXtisdjjepOKU06A7MCD
         LMLAojzdZipZafIv0wyZpSm2n9FEIW1GPPSRmTUyapeNid/TC9joeyELVT5bd5sizpix
         BezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020217; x=1796625017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbRCQ4hTY+Kjiy4fRUKanEk/yMd17FKToOUXq2lP1kU=;
        b=Anfe7zCFIe+QMBUoSKMI3BYUdpqc2L7r9M2wB8FlPCAq7X+8c9Od8aNb3reBcnqLqS
         ERAWYs0fdG/B9v2dCUO7GsseaVfUyiJTOXkMbwngQ1Mea0ew04P7jWB8o0rqgXtYH50j
         BsdCHBwHHO6q9hK9jLkZStfJObIKVhwI//fbkiVO75fQNo93jl/bQEXFpEyKIJVXDea1
         OKTHNngX2MFVCvsoLScWAZHTPX3gw+6W0DQq3Hu7d721r0TKnC8n2y1vJp+m/SBiTASr
         GJKhtZMKVG88ngrmyBW5/eQD6qt99Mn/D2qXNST9YLZlaaj3hbFbQTgoFZgtVQJE6FYW
         xEXA==
X-Gm-Message-State: APuU4Z93dId74ann1c3yb0r4E+LmGSRCow6oX9R8eYod6G8ARaB/cyGH
	U6vPzirWdV1d4zmQOE3fvWABvdghZtdR1wNLQOCHixTzw8swObHsUS5S
X-Gm-Gg: AZFdTZfelKTVUkOk0OIf3jKZ8aWXDslXwDVei0iD/3BULumP7F8SurJZIJCGXw6bB6J
	7rgS/r4xj0OoKvudBs1tBA7Bglc8bODrES0os6P/HjkJApxBE6diCodTA2PNHA/I4nhym6OfhWO
	2JFCypOYf8tXa6c7lkrgHffGCDliH2CZjMvHlwLRlETPgzi6GZxhrJkOdqQHtYXvIZEztnIFdwU
	+DTN3Yr85fiwhs4AxIaw5+3CXOYSEBu9Gufn4dbN2OwmhzaM+Rg/HTuABoYpL1NL6c+dtxkPbIT
	yi0Xm0f7a0P7wU4L5SCmSDiQd4DjzWsj0AKuq1T3z+7PLz+Zbh8hD1U0fYoN4IVcbMee3/uvxcm
	ud0d6TSnsNiqhS/9bBrwwNWySfJEyyRHHzcV4InRMRZVeP8HM0MOd98rVqJC2agqTu4mNnKkUPl
	9EMRU/nQr3yXsqmD5LQFG6VE+Wj/HgfIfLk/gCGTFVKt68YfdqD9AMZHr085T/+PgZpc4o3jIl4
	vmoD9DOrDKZtEXkEeg1DVLVJAW5x6f6JSk1mNMvI6KZ7JRlPXJKH08sWL0x24wMYDmNO0oabC4D
	Ni4bIrIEtQMXBWWWW4PFTx+3nmDlKdO0lOOlHv6kZqFBtSNCmQ8tKxZ1z9Lnz9QRLZC7m8iOCNc
	WSVJH8K0=
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr33982459b3a.22.1796020216326;
        Sun, 29 Nov 2026 22:30:16 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm17490365b3a.7.2026.11.29.22.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:15 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: rp1: Return -EINVAL for pin settings that are not enabled
Date: Mon, 30 Nov 2026 14:30:13 +0800
Message-ID: <20261130063013.830741-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

struct pinconf_ops says that pin_config_get() should return -EINVAL for
a setting that is supported but not enabled. rp1_pinconf_get() returns
0 with an argument of 0 instead, so callers can't tell an enabled
setting from a disabled one.

This shows up in debugfs, where the generic pinconf dump lists every
bias setting for every pin. With a pull-up set on GPIO17 of a Raspberry
Pi 5, pinconf-pins shows:

  pin 17 (gpio17): input bias disabled, input bias pull down (0 ohms),
  input bias pull up (1 ohms), output drive strength (4 mA), input
  enabled, input schmitt enabled, output enabled, slew rate (0x0)

Return -EINVAL when a boolean setting is not enabled. The slew rate is
reported as a value, and 0 (slow) is a valid one, so leave it as is.

Tested on a Raspberry Pi 5 with the Raspberry Pi OS 6.18.39 kernel,
whose rp1_pinconf_get() has the same structure, by setting each bias on
GPIO17 through gpiolib and reading pinconf-pins:
- before: all 54 pins list all three bias settings, and all list both
  input and output enabled
- after: GPIO17 lists only the bias that was set, no pin lists more
  than one bias, and the 26 pins that list both input and output
  enabled really have both enabled
The mainline change is build tested.

The bug was found and the patch written with the help of an AI coding
assistant (Claude). I tested it on hardware and reviewed the change.

Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca..7fabd61de5 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -1545,6 +1545,13 @@ static int rp1_pinconf_get(struct pinctrl_dev *pctldev, unsigned int offset,
 		return -ENOTSUPP;
 	}
 
+	/*
+	 * A boolean setting that is supported but not enabled must return
+	 * -EINVAL. The slew rate is a value, and 0 (slow) is valid.
+	 */
+	if (!arg && param != PIN_CONFIG_SLEW_RATE)
+		return -EINVAL;
+
 	*config = pinconf_to_config_packed(param, arg);
 
 	return 0;
-- 
2.47.3

