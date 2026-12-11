Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996302;
	b=gN9t6hj9m0tlf9nvJRHPduwW8qbLVvou46lNjZAZLnMm5fSC6CDODECbk5F2yQnAdMOL
	 6Ij9ULZDvGWxlPYKOhq5iVzDfD4xCNATl/Bcq6bgBjDQadPZ599OZXPMXeo/beAlYEnwh
	 0aGnE7Lm4NJgYM/+1uZTkGYzHbtw0W1Ty/1dG/O+BEtRxlMUaigUaBcAoV/lmCfhSU9Zn
	 swzC/8y9cNQJ6mA5Vo1VsW0C11Kecae8sC5ARDBWwfJ0lVp8KX9Ll9Hh4mjqyMaBfWrK2
	 P8h8pli8qfNL9OTGw2bI8rxikwtsb8QZ0P2/dIwg91+3cBAU9TIUEmqq/Z+GreUJjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996302;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TVqE+Y1AtEwbSQ0/MIdxXF3Kn+Z3fAbqOmphCx+PfAo=;
	b=ux7+2LQSVuiZzK7N3eAu8nfIJlOPenyf8Bm3nI0HCx48ryOTbRvt8F3QZRLUXnzysfdy
	 JJiV6pVZ8XRjXH//rIsWdq3VQGHdEL5EOkZIQatR7WFMcObmjBkhG/bXrJKKL+iD7nC7m
	 ZGBYuNyaT7oSXGcoHGoUGZwAzmC0U2ZNkxsxj6TAN+wfotk/OthOAN8HByIvnKeijreYz
	 NL1BBWkPadymSd8ZnZTAD1zB3Uzt3ipkEgw+h2GXGh5c2gqOzlbBdZMOkToyomZ+zglfx
	 N6NYbj9tr8tFmRaqInBc4uOnPi6cFIG8rbbHcofqRQTVu19Ys/l5As6g1daFYY3IqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CKulGZMd;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1DC606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CKulGZMd
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d33d1d;
	Fri, 11 Dec 2026 21:38:15 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: ray.jui@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brgl@kernel.org,
	florian.fainelli@broadcom.com,
	scott.branden@broadcom.com,
	j-keerthy@ti.com,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/3] gpio: Detach chained IRQ handlers on teardown
Date: Fri, 11 Dec 2026 21:38:11 +0800
Message-ID: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa265536add03a1kunm9aa49503df720
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH05MVkNLQxlNGkJOHU9PQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=CKulGZMdhAUPR34HgOuNGQeNqPYaBxslgUU4wC6TKVN0eOt99xD9cGazhY6NZ1302Almqdpo2XIohfezJRB7OMJnZa+YoSaytjzXk3qJFehVP8c6y1k9cC8BGfS40t4ZXLChak1g8GabCPvEx7/o3knrYZ0Oh/0Xh0e0sAF3YV4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=TVqE+Y1AtEwbSQ0/MIdxXF3Kn+Z3fAbqOmphCx+PfAo=;
	h=date:mime-version:subject:message-id:from;

Detach the bank handlers on BCM Kona, DaVinci and RTD1625 before
releasing the controller data they use.

Guangshuo Li (3):
  gpio: bcm-kona: Detach IRQ handlers and remove the domain on unbind
  gpio: davinci: Tear down banked IRQs on removal
  gpio: rtd1625: Detach chained handlers on removal

 drivers/gpio/gpio-bcm-kona.c | 21 ++++++++++++++++--
 drivers/gpio/gpio-davinci.c  | 42 ++++++++++++++++++++++++++----------
 drivers/gpio/gpio-rtd1625.c  | 22 ++++++++++++-------
 3 files changed, 64 insertions(+), 21 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
