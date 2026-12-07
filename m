Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608421;
	b=hO/xLD+1HUK5roBssLKdzEb1IxB26E1Rf8scm4G7G1V41s5XKSmrGztnHexLTHGbGF8I
	 zxTnb6RbDf8/Jvp85MeKlIWPREf4POIMByb4zKRFVPg0Yabu7amJOpRrJH+Jeo/ZnXBWD
	 IuS2VLOzTFTb3QNqksnu74ihS9jHropW8r40uyAS8eCnR/YEEwG4qTzai2XPymN/tzbv5
	 YSf7EOph5GzsW6SF+nzTQqz7KiY6dKIkKLobv3gbINEMgwG5rYDotH/GxRSdxp5vzGMzM
	 QuP82NEHiCv5EMGl35NP7OUF+M9/4Mzyj7+a4emSZqo1KvRmG+HokhT2EUft0O7WIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=O8v8uVci5SkRx42/W6GLABB4yPpxnuNiWcohyw38OtI=;
	b=5dy7/WuGJVp1QJGKKul3NW5QSmCMqZg84xkn6NlEAJia5QbQGyuRNGTeziZ8zluzcKaz
	 65RDaQTbsYlGAEGYjSC/FysJsbAoaqI+d4yweOkym9zc6cNZG6lO/VzIz9fMxgx1RinyP
	 lr45p3zGaA1BGtgx37/XzT8KJQMzZxBEzyGpujIuOPfcbPov0zMhJ2LGygtH+C7wHFSzk
	 m2tu8wMG8hU9fpX6gzAfzha3BUEqC5cBkRiB+4q13g4IX9uMpi9c+FkSg3AxBsuWZ1H5l
	 AhFQuDYC2uh26SL50Qag68mgKArMIkM9aJ5/WeviD+ANlF9NMPO3a0z8zhft9Z1Wntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1312B606A69A;
	Mon,  7 Dec 2026 01:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1312B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=O8v8uVci5SkRx42/W6GLABB4yPpxnuNiWc
	ohyw38OtI=; b=mxC8tqbTzwRv5pz9ZiDG3xJFtOBG3xoT0YbBkZ0iugbGB+jyFn
	fXDp6vcKMGzPL1Ib7UxaggpNLhBlG2cCjZv63yAAbPOHxepXqctVd2oKm6ShTAIl
	0WDAG16vg05+CZ/oMAfpzTm+04bKMjNpTcShwOYXVMHB08d/0ZqpwGDds=
Received: from LAPTOP-ECE3GPS9 (unknown [2408:8670:ae1:0:5fc1:d9bc:99cd:b36a])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBmLMaaERZrM2oDAA--.3350S2;
	Mon, 07 Dec 2026 09:53:31 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: "Vaibhaav Ram T.L" <vaibhaavram.tl@microchip.com>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] misc: microchip: pci1xxxx: use a raw spinlock for GPIO IRQs
Date: Mon,  7 Dec 2026 09:53:29 +0800
Message-ID: <20261207015330.2041-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261119023624.689-1-23159100078@stu.xidian.edu.cn>
References: <20261119023624.689-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBmLMaaERZrM2oDAA--.3350S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWl
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvY0x0EwIxGrwCY02Avz4vEOx0_KwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262
	kKe7AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8IdgtUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUACWsVd14wxwAAsu

Hi Vaibhaav and Kumaravel,

A gentle ping on the PCI1XXXX GPIO IRQ locking patch I sent on
November 19. It switches the driver's register lock to raw_spinlock_t
to address the lockdep warning in the GPIO IRQ callbacks.

Could you take a look when you have a chance? Please let me know if
any changes are needed.

Thanks,
Shuo Qin

