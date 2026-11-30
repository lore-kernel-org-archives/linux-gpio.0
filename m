Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=RRfI592RM2X1iJPsOy2ZejBmS/sXc2KT1GRYEjOe77HgiexgF49gLI1gRFHguxHPyEsJ
	 2lGNhwsvpa+9MqvB/iUZ9cHAFDzEc1Z7wgOHJcXq+mDgTm+7VSVnBZkqWA0jS5AS6H/QK
	 RfpXKNBt7GTrJsRIZDz33F6IPIn2uhF1owHXA2np3z6YDOzGh+KviY96Ro7OBCKLtoZrL
	 eLZ8wJXMjka2Fpekd7Vw9khgXFJXExnuQ79ZkiXw3IC8llaNH7RzBAhjiy8aHEP/fjHIR
	 ZP+Ll5Ust7C4V+lLvvJhag23wFklUf6LprRja3Ce5nk/EEsZSyW868qwbMB7nso8HgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
	b=gIlGeEJTi64miAyEWuyzAkWBOxaZiiJUWsYrS8S/MwovELC9Nwl0P4zMqRSwjojohlGU
	 Q7UFpVoO8zFUmBYpeP/TwJyqwC26T4/4ctTf4fOJxwDIAvwtAz3Gz4v3bouu5zxlOnCAO
	 fou+PBZXdyxiMq35Lh+KKokvKMo+jYnReg1U2aP5u7iEPeFXcey61PQbQ8kBdSTupIeQS
	 W1Mblwoj3NC3xXvdA9cYbee53WimrVnU7eqG3bS7/v3b+k+fsfYhE1IkMcOurM1iVja5Q
	 vjA600KBsj5NbfzrXsFcrAR9RNZDSxmF2uIF0Ml/TKwW89GRt7nA7TzQAcu0+UbT6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DA1606A32E
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04244c3d0so80384515ad.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037953; x=1796642753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=Gi6V5eWalttylgy0p/V1z3Ckr7NSVyqtCri1RzWBLpDIYmL7gqFl89dBvcdWRi/2Fv
         Y3H64MtMJVLkAG59EWToGacXfK1y+2ZAPJrxx31qSD5IT3zlfWb3Nt0B+9fiNKEhxQip
         C9XB/weLmjahFMl5EcXmaGGqC9YFMDq//+lRuhNSYSEUDpCU5VHl/Py/Bwn5bHqbHEjd
         trIe1h2BmwEc+HKih0d5DA34Ita/NSdbGTMqsRDo0gptlBCn2TL9HKeGKq37pwYUT1O4
         0A5KIz/w+e/IfNC5xDgtBM/OYQwx5a7X6u+mS+EaymExml3qpL4l6c9cBLLClO2itCU8
         GcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037953; x=1796642753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=uvrcTeaYEQjtk26T63I0E2eLlfBFnlWWa9+n8/3/ZZSCemMmSCz1MGsT0XiBiTE1Cy
         CGp2sIAmoFx2lw8Ti02azjiBWldv3grBabA6aTgF7c/aL+3hbvwEsF/n1om41tlOigC7
         r06cm9MXAcLmGbmo7J+/f1l14RmPYsoKvTevRUqwAoEr1KHroc4Ig+bW+TRk7IyHLIes
         sJB3qnS3HKGBI/c84/GGV5sR1/hnLBbF2FzveVvq45+UID9CRMJqVZ5MUKhXt6EnUwTQ
         6vApG1p2caqfU9HcL/J04NsubP6gqCN1k/yufkzcshJJZu6GNS/5p1poSQ4UXcNAQwLv
         f3+g==
X-Forwarded-Encrypted: i=1; AL+hErEKy9PUVn9Q9xcntrcG0XCD9FxvokolDxTY27vEW5q1+ZbAFA+OaHSElRd10ysUGcDLMk8MFGJuBFNk@vger.kernel.org
X-Gm-Message-State: APuU4Z8oYorIvvHGIyFNavsAqiBIEBBF+gJ4G6NX2kSrve9BtNmqMWNw
	GQ54FhHpeTqEYPOtPVFBrnw3Q7jQrgfIjqPkMvgvYEErxEQoO/rpsdWa
X-Gm-Gg: AZFdTZcmxPr5ucUjC6F+Vo6c7fyAQpgeIUwxu5oJ3F5uQYUmBvhdBWVehS1KvKidpwQ
	xRACI5R0JYP3XNsIL/8XTV+m5MGKLeMpcpfkL6DijCXKc0Ww4mJ4DoYAedJ4Z44sgbf0npY9WcN
	HzpAWXpE6SWBzS5lFfVEXiHFSrDZha1iqW9HOEsBzeSCgpCqxdFV65CjJgevitez3824BBrWI5S
	o4ulYq2o2ERLvMpHn5rqeqK8cDOMFQh6zeZ8rTKfEDgH37+GN9nsyYkMmEu4n0hrndaN21ZA2mu
	in7y9L1ADNvsE87jx73yvQEO2EuqoB4G13x/5iXbrPKoEoH6Xp5qrNIYTczJQipBOpHSXZ0UAcs
	Umg9bfDJFLevY1ReQrPf8spy2gUPlXrUPt3T+vhCbso99ZA40NS8qNbr8MNm5dZQAXatJZetXhY
	Ku9PTyZweS8T/Zekc7+T3+lzONwo10BxuaMZugLEg/As8jb4koEKjEcCOCXD1GzyYEiEIdsqqTo
	2b5unzIn92qHidZTUESexPfKoZSmax02k4kB0hJPCr499sUfziLLT7qktCDn4HncfIQuDIZvp1I
	jZXSmnkpvhVAXGxxdLRM+oCVeY+N3JU=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr33913954a91.26.1796037952715;
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Subject: [PATCH v5 0/5] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
Date: Mon, 30 Nov 2026 19:25:33 +0800
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAC1dDWsC/5XNy2rDMBCF4VcJWneKNLo6q75H6ULWJREklpAc0
 xL87lUCAZOdd3Nm8f130kJNoZHj4U5qWFJLeepDfhyIO9vpFCD5vglSVIyhgFsZs60eSprcXC9
 gvYc0zY5RqV9HgHYrJdcZgtGjoIFxJQXpZqkhpt9n7/un73Nqc65/z/zCHt9Xie8sLQwQInJEO
 zBllP86XW26fLp8JY/Sgltd7tURKDhD9RBNlGqI7zrf6mqvzrtumOfSDaNFod51sdXNXl10neJ
 ANYuCaS+3+rqu/x4gwz4EAgAA
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
"UP Squared i12","UP 7000" and missing groups and functions data for 
INTC1055 & INTC1057 & INTC105E.

Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
on the AANT0F04.

There are no compile-time dependencies for each file, all pin groups 
functions data will forward to set default when pinctrl upboard probe.
It shows an error when run-time dependencies are not mapping to right
groups and functions.

The pinctrl-upboard is provide additional driving power and pin mux 
function through native SOC pins->FPGA/CPLD->hat pins for flexible board
level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
Changes in v5:
- Update the fix patch to use `if` statements for improved readability.
- Link to v4: https://lore.kernel.org/r/20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com

Changes in v4:
- Add an index for ish_uart.
- Update the fix patch using a better approach.
- Link to v3: https://lore.kernel.org/r/20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com

Changes in v3:
- Update detailed description in the cover letter.
- Update fixes patch detailed commit messgae.
- Correct the I2C group mapping names for the UP Squared Pro 7000.
- Link to v2: https://lore.kernel.org/r/20261125-upboard-pinctrl-add-intc1057-intc105e-support-v2-0-c8079f8f569f@gmail.com

Changes in v2:
- Add missing SoB.
- Fix CPLD I2C pinmux-select by good method and update commit message.
- Link to v1: https://lore.kernel.org/r/20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-2-f2322a91686d@gmail.com

---
Gary Wang (5):
      pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      pinctrl: alderlake: add some groups and functions for INTC1057
      pinctrl: meteorlake: add some groups and functions for INTC105E
      pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO OUT not function mode
      pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boards support

 drivers/pinctrl/intel/pinctrl-alderlake.c  |  40 +++++++++++
 drivers/pinctrl/intel/pinctrl-meteorlake.c |  32 +++++++++
 drivers/pinctrl/intel/pinctrl-tigerlake.c  |   4 ++
 drivers/pinctrl/pinctrl-upboard.c          | 111 ++++++++++++++++++++++++++---
 4 files changed, 179 insertions(+), 8 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261124-upboard-pinctrl-add-intc1057-intc105e-support-e87b40e13654

Best regards,
-- 
Gary Wang <is0124@gmail.com>

