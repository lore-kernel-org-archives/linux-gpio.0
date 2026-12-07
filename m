Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651203;
	b=PPY0BY9hxyWcr3i4SRhQEu3xxkFNxl4zypLR4cZuBeSLaFXPUbsfyH9tJjQ+U0r33aQc
	 PMy/lzgwtrgO6ft6+ct/IAEgUC/D/izmcRu93cwo+yamXOHASvYOF1SgZnfcf7J9UpI3F
	 hhM9+tQEAIKnsZ6gPZHayiQpvIuVkk0bkmMJKVjslRypOznPJAUp9dM8FsxfzZ+PkJo8H
	 14kb+eOAUmQP9o55Rn52WqbSbOP0WOrYmi2rRj1+zPZXyn8ZzbGM61bY5teqX4m1lMq4c
	 8qIoDteur58ebDUrpNF6UDxMv+uCo0tHvxJi9hbo/bSX8OQk9VkxShfU6IF9SVqz9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651203;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 References:X-Priority:X-GUID:X-Has-Attach:X-Mailer:Mime-Version:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kvo6Qf/gSEK2ZWSGx0/DJQsy41YkZNNFdITaWsfr2SE=;
	b=5nWHQ3w+pe3UjQC3Nte+e54QZ1T6fCAKTAQCApHnwLrCMxFKlqEvifjYi3A7Z1Rs6Di9
	 BpafVXZ2b0VHa6a0vpEmbkqDafUOvSjkSxKhIXIMa6b50p34JixRkPMUUL+/qBUDE3iwO
	 wwaq3M/mfsR9IV4WKy8/x8W7qVnhLeebUjP6mf3oKBLod8eMNOzT/7M6YFZ5F4Rl1o5YQ
	 3tm0Vj2pvhzM1Bzoa5zyu/7Og7NtEsbUMfXfFW40Y2LalEpjCr5q1ZDqNb5io9nR21Y9G
	 /5oC52qRsPIJPqjTQc+DQkKdxC8lCf026mFImRaVoAQFYhhKvSq1tQgGSPJNxPqF62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cbWwElHO;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F171606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 13:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F171606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cbWwElHO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Mime-Version:Message-ID:
	Content-Type; bh=kvo6Qf/gSEK2ZWSGx0/DJQsy41YkZNNFdITaWsfr2SE=;
	b=cbWwElHOvRUXAtfWo80bbE4KPtBfPBCYesdDbvyTFURmNJOQhCQOc1LMGAgMtk
	Kqls/DRBqyU3qfy9AOCAyTODBh8UJL+yD+Lio0XvZ9fw6DziUCB2S+LpuPcjRkO3
	RSrwlpeR+lIswgr72Gdiiyrwb7m2SebIQgWsWJzmtKeuI=
Received: from sh-lzhao-lap (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9A99uBZr9boXNA--.34951S2;
	Mon, 07 Dec 2026 21:45:34 +0800 (CST)
Date: Mon, 7 Dec 2026 21:45:44 +0800
From: "zl020895@163.com" <zl020895@163.com>
To: mwalle <mwalle@kernel.org>, 
	"William Breathitt Gray" <wbg@kernel.org>, 
	linusw <linusw@kernel.org>, 
	brgl <brgl@kernel.org>, 
	"Petar Stepanovic" <pstepanovic@axiado.com>, 
	"SriNavmani A" <srinavmani@axiado.com>, 
	"Prasad Bolisetty" <pbolisetty@axiado.com>, 
	"Tzu-Hao Wei" <twei@axiado.com>, 
	"Karthikeyan Mitran" <kmitran@axiado.com>, 
	"Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, 
	"Lee Jones" <lee@kernel.org>, 
	andriy.shevchenko <andriy.shevchenko@linux.intel.com>, 
	longzhao <longzhao@ambarella.com>, 
	"Joseph Telaak" <joseph@telaak.dev>
Cc: linux-gpio <linux-gpio@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
References: <20261127145232.814492-1-mwalle@kernel.org>
X-Priority: 3
X-GUID: FA47BE5C-83B0-499E-8729-46070A7AFD01
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[en]
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <202612072145443478518@163.com>
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
X-CM-TRANSID:_____wAX9A99uBZr9boXNA--.34951S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RiGYJUUUUU
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7R6tH2sWuH4oxgAA3U

T24gRnJpLCAyNyBOb3YgMjAyNiAxNTo1MjoxNyArMDEwMCwgTWljaGFlbCBXYWxsZSB3cm90ZToK
PiAuLi4KVGVzdGVkIHRoaXMgc2VyaWVzIG9uIEFtYmFyZWxsYSBDVjc1IHdpdGggZ3Bpby1wbDA2
MSBjb252ZXJ0ZWQgdG8KdGhlIG5ldyBjcmVhdGUvcmVtb3ZlX2lycV9kb21haW4gY29udHJhY3Qu
IFVuYmluZC9iaW5kIHN0cmVzcyBhbmQKZ3Bpby1oYW1tZXIgYm90aCBsb29rIGZpbmUuCgpUZXN0
ZWQtYnk6IExvbmcgWmhhbyA8emwwMjA4OTVAMTYzLmNvbT4KwqAKQmVzdCByZWdhcmRzIQpMb25n
IFpoYW8KCg==

