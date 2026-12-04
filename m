Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350563;
	b=ornwzIan+ekmOaSLrtr6YamtUOBcHnuCBSrMvBTEQMx9pe3ksESgXjV7YKDiZQttu0u0
	 +1UYdiSJT7jtR1qr7rTiI5bznNczHXOebfYpEIJwylozYtHwlF9BRjckwpSZqWnagPh9m
	 BPzyQXGsad0Hkx+PB79KafqpvQWhtzxK8JwCVnvy3gGd0E7UlqROgatWEuCute1IJrWNh
	 xZGwlAcL3Tm7bAxD6OGQGkb2ijh6ICHLvFb/POAnJhLViU8Ebc+umWNtggGudm0qzwC4p
	 3mTvt2OtNBhNas++GjZif3fs2A0OVYx3AjH+gUXPSAEOqr7A3NIR2Zpgc0h1KmIaEeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-TM-AS-Product-Ver:X-TM-AS-Result:
	 X-TMASE-MatchedRID:X-TM-AS-User-Approved-Sender:
	 X-TM-AS-User-Blocked-Sender:X-TMASE-Result:X-TMASE-Version:
	 X-TM-SNTS-SMTP;
	bh=fvUEa4kuZs3a9fOFVKxt0+oliT2//7Klq7zlkoodWeQ=;
	b=ThI8+/WYVlldpgGvhJo0L4Y1GqZqRH2uMEZrBiIeLN42FB3+0na5arjyc+DRrQNMygFQ
	 eWJ+buuT1AlOOYyvAiUocYzsVumZWt6kb2JZkLfP/fGEzJ30+GKUHKQctK0Z34iiQ2V5c
	 XOD62LTwyhmgDOmNf/VWU12GtUnv1sboEYFIMI6g6ZAXUaAQsmtjxnqy4CTl0/AhIFp+b
	 OOGaikB8mReYoVjtqewIl6PiPUq2T3epqChTVupSxofyur+6SNLHziXFngRQKkdZwXCb1
	 1OaTAp8E2oj3ETXPyvqj90APAVRxofac2PZSqCUeJAWXoJDrb6ymKwpDD+RDHpPRTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=PmYflCWz;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0488E606A32C;
	Fri,  4 Dec 2026 02:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0488E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=PmYflCWz
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796350563; x=1827886563;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vfwBKWVgNgz5Gx9okwRCLC7gs9r3cuXhZ5oPd2R08R8=;
  b=PmYflCWzsmFXCYNZj+1y7OYEHWHsRp+XuGClPPEEKIqy8i75KRfkBd6b
   3qNW9K4xbhvzQUiK1VobysbZeET+Gf2CVSuDUo9yilNSPxdCYoV2skzxk
   HCbbojfXIzJt2CkEXsKnvjvTRQEDvOzXwj6eDhOSSpHcLceNR6beKvVJr
   Q=;
X-CSE-ConnectionGUID: Sz9uxyXTTReeN83ipMTvQA==
X-CSE-MsgGUID: XX4NVryLRH+4XNa6JupVAw==
Received: from unknown (HELO APZA006TMD.corpnet.asus) ([172.22.47.66])
  by ms.asus.com with ESMTP; 04 Dec 2026 10:15:55 +0800
Received: from mymail.asus.com (42.79.173.80) by APZA006TMD.corpnet.asus
 (172.22.47.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:15:52 +0800
From: Szuying Chen <Chloe_Chen@asmedia.com.tw>
To: <linusw@kernel.org>, <Markus.Elfring@web.de>,
	<linux-gpio@vger.kernel.org>, <brgl@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <Yd_Tseng@asmedia.com.tw>, <Jesse1_Chang@asmedia.com.tw>,
	<Richard_Hsu@asmedia.com.tw>, Szuying Chen <Chloe_Chen@asmedia.com.tw>
Subject: [PATCH v4] gpio: amdptpci: add support for AMD PT PCI controller
Date: Fri, 4 Dec 2026 10:15:35 +0800
Message-ID: <20261204021535.5199-1-Chloe_Chen@asmedia.com.tw>
X-Mailer: git-send-email 2.48.1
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
Content-Type: text/plain
X-ClientProxiedBy: APZA003MDI.corpnet.asus (172.22.47.31) To
 APZA006TMD.corpnet.asus (172.22.47.66)
X-TM-AS-Product-Ver: SMEX-14.0.0.3239-9.1.2019-30360.003
X-TM-AS-Result: No-10--7.305300-8.000000
X-TMASE-MatchedRID: GQw6Xh/XS6VJgCmvore+f7Iyl8KAIcW/polXqDXvwwpeI9IT4juafRxN
	chz8YyqGcNemmRu1D13VZAhrcVL/wynXF9niKMSLCqJ0RbJ3bb3PaW4rD8GWjNTHFoOVTUKPa+J
	/7rGlx9XJmFqbZmpmf4Z16UXrFSk9d8I9llA0+y8Mfiba6PAK27/9l9LtinWjVc6oxg15iGYRLj
	qoJJt/9XwuCMDi78rn+IXNEO3LsZJxg7svMtapLrAdecdWQCzFy4offpx2osh1ta57u5+LMuW5t
	4/ItMx3oLLb3CVAIaNYVoXTHCYBCKl/pcz5Ura5
X-TM-AS-User-Approved-Sender: No
X-TM-AS-User-Blocked-Sender: No
X-TMASE-Result: 10--7.305300-8.000000
X-TMASE-Version: SMEX-14.0.0.3239-9.1.2019-30360.003
X-TM-SNTS-SMTP:
	8A23E28D1566C70988DBAB08739F5B009CEF3686244ACB5D68A54D1E37F139B42000:8

Hi Linus,

Thanks for the review.


>(...)

>> +#include <linux/bits.h>
>> +#include <linux/gpio/driver.h>
>> +#include <linux/gpio/generic.h>

>> +static void pt27_irq_ack(struct irq_data *d) {
>> +       struct gpio_chip *gc   = irq_data_get_irq_chip_data(d);
>> +       struct pt27_gpio *chip = gpiochip_get_data(gc);
>> +
>> +       iowrite32(BIT(irqd_to_hwirq(d)), chip->base +
>> +PT27_REG_INT_STAT); }

> No need to use the lock here? I think this should probably take a lock
> and use read-modify-write, think about what happens if two interrupts
> arrive at the same time.

INT_STAT is write-1-to-clear, so writing BIT(hwirq) only affects that
line and needs no lock. If two interrupts arrive at the same time, both
bits are set in INT_STAT; the ISR dispatches them one by one and each ack
clears only its own bit, so the other line stays pending until it is
handled.

> Other than that it looks good, but look into Sashiko's comments too.

I went through the Sashiko review and addressed the points in v5.

> Yours,
> Linus Walleij

Best regards,
Szuying

