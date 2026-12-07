Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618096;
	b=gJc8SFVEncEdItYYX6/GctVwXj7mXfZrgKXeM3YlfmOFDAMMjUTZIV7/TVe/nXtpFwIS
	 J2RBCdU7nuYtTPAwC56M64QwvmugKYrjlYzvtZ1z+GR80KRFF4gepurayUN8geyLnmU2k
	 D0jhM/PeF2S7Ly61PHa0/pkRvh7Kku7QMeobbBDEon9iNW0Xwt1lvzZ5BRXJpxw76KX6v
	 VWajWX1aS2tFWJscdY5NAcjF2AMqTvHjrN2uZIA9fZ5UjVzJwsWoA31+7wchDNSDxaLn2
	 2ANOr5sI5afg1O68IpnenzRpuGin3m6zo0Rx9ureO7t+dvyWt+bEZlgavXgxCkRef4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618096;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=xONokDVqyevzfnSSC8jbdjoNr1rUehkSXVj4HRa3RTQ=;
	b=yJT+YxuUq4E6Cj6b/7RsN66H0uzcftb/xzofg/d7i+UjEo4nyr722m2kcN5mFtpzcVp4
	 ZViw/G896sgsHhJjJ32xRwy2Rn3thmPSauiPrwLMRrIBQBXI/NVLXgql0b2GBwVqmgL5F
	 qxfPR2XYyyXYOSw0PeRIwpkdjMiicFP4fOJl4fcBofrIhX9b7M3OjitkH/s2ZxwSmNiHK
	 zUuDE66SllB1rueVtp6E3rO+MlkwKzYfcNEOSiyPyPOxlRyN5cF8x++jyUTvqcu8AAsMr
	 gKjhuieX3Ykb2u9AQJ9dBp/WwAA1mzGoxVogIu6e6nA291NxoN8hVJ1WTZrC373+pjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="DbujI/aE";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA3B606A31F;
	Mon,  7 Dec 2026 04:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DbujI/aE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=xONokDVqyevzfnSSC8jbdjoNr1rUehkSXVj4HRa3RTQ=; b=D
	bujI/aE+P6FSzFs14yGOAiABEIGhJdlsw3xSwLznrlji7V1ZBn0MCsVMJa7oHhaS
	Y4gLsVmkdXhndkViPhLpdbzqe4K2NHlnAh3fd4tMmSdGZYvywnasUJuafy7jShGq
	nIwxHL5Zo75ItRo9WZVlX2aWEDIi2oH4zFZkLdyXKM=
Date: Mon, 7 Dec 2026 12:33:30 +0800 (CST)
From: zl020895  <zl020895@163.com>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Michael Walle" <mwalle@kernel.org>, longzhao@ambarella.com,
	"Bartosz Golaszewski" <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	"Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Mika Westerberg" <westeri@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re:Re: [PATCH v15 03/14] gpio: regmap: remove gpiochip before
 tearing down irqchip
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <axKnbV-Uew_7pRgX@ashevche-desk.local>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
 <20261118-cv75-gpio-v15-3-e3c563673fe1@ambarella.com>
 <av6n3oNVl2pyeLBK@ashevche-desk.local>
 <58bc2391.8c7d.1a2178371d0.Coremail.zl020895@163.com>
 <DN54QQWONZY2.188GEUWLPOSOS@kernel.org>
 <axKnbV-Uew_7pRgX@ashevche-desk.local>
X-NTES-SC: AL_Qu2SBPqat0gq5iiZYOkdnUoTj+Y/XMK0uvwk1YdVc8AFoB/P+jEiXl9MGXDr3N60ByC1ohORQgRk5P1ER6VBTLVczXbUbBAonU9XLywShw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <778fc2ff.4103.1a24ec740c6.Coremail.zl020895@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:hSgvCgDn9+8aNxZrkTR9AA--.8070W
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7ho0pWsWNxrp+QAA3l
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

QXQgMjAyNi0xMi0wNCAxOTo0Mzo0MSwgIkFuZHkgU2hldmNoZW5rbyIgPGFuZHJpeS5zaGV2Y2hl
bmtvQGxpbnV4LmludGVsLmNvbT4gd3JvdGU6Cj5PbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCAwMTow
OTozNFBNICswMTAwLCBNaWNoYWVsIFdhbGxlIHdyb3RlOgo+PiBPbiBUaHUgTm92IDI2LCAyMDI2
IGF0IDEyOjAwIFBNIENFVCwgemwwMjA4OTUgd3JvdGU6Cj4+ID4gQXQgMjAyNi0xMS0xOSAxNTo0
MDoxNCwgIkFuZHkgU2hldmNoZW5rbyIgPGFuZHJpeS5zaGV2Y2hlbmtvQGxpbnV4LmludGVsLmNv
bT4gd3JvdGU6Cj4+ID4+U28sIEFGQUlSIE1pY2hhZWwgcm9zZSB0aGUgcXVlc3Rpb24gdGhhdCB0
aGlzIHBhdGNoIG1ha2VzIHRoZSB1bnJlZ2lzdGVyIGZsb3cKPj4gPj5ub3QgcmV2ZXJzZSBzeW1t
ZXRyaWNhbCB0byB0aGUgcmVnaXN0ZXIgb25lLiBJIHRvb2sgYSBsb29rIGF0IHRoaXMgYW5kIEkg
Y2FuCj4+ID4+c2F5IHRoYXQgdGhpcyBpcyBhIGJpdCB0d2lzdGVkLiBUaGUgcHVyZSBjcmVhdGlv
biBwYXJ0IGlzIGluZGVwZW5kZW50LCBidXQKPj4gPj50byBmdW5jdGlvbiBpdCByZXF1aXJlcyBH
UElPIGNoaXAgdG8gYmUgaW5zdGFudGlhdGVkLiBTbywgeWVhaCwgdGhpcyBwYXRjaAo+PiA+Pmlz
IGEgYml0IGNvbnRyb3ZlcnNpYWwuIExldCBtZSBzZWUgd2hhdCB3ZSBjYW4gZG8gaGVyZS4KPj4g
PiBIaSBBbmR5LAo+PiA+Cj4+ID4gQW55IGNvbmNsdXNpb24gb24gdGhlIHVucmVnaXN0ZXIgb3Jk
ZXJpbmcgaW4gMDMvMTQ/IEkgaGF2ZSBhIHYxNiByZWFkeQo+PiA+IChTYXNoaWtvIElSUS1kZWZl
ciBmaXgpLiBPSyB0byBzZW5kIHYxNiBhcy1pcywgb3Igc2hvdWxkIEkgd2FpdCBmb3IgeW91ciBw
cm9wb3NhbAo+PiA+IG9uIHRoZSB0ZWFyZG93biBvcmRlcj8KPj4gCj4+IEZXSVcsIEknbSB3b3Jr
aW5nIG9uIGEgY2xlYW51cCBhbmQgYSBmaXggZm9yCj4+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L3IvMjAyNjExMjMwNDAxNDIuNDg4ODAtMS1qb3NlcGhAdGVsYWFrLmRldgo+PiAKPj4gVGhpcyBt
aWdodCBhbHNvIGhlbHAgd2l0aCB5b3VyIGNhc2UuCj4+IAo+PiBJIGhvcGUgSSdsbCBoYXZlIHNv
bWV0aGluZyByZWFkeSBsYXRlciB0b2RheS4KPgo+VGhhbmtzISBJbmRlZWQsIHRoYXQgbG9va3Mg
YXdlc29tZS4gSSBzdWdnZXN0IEFtYmFyZWxsYSBwZW9wbGUgdG8gaW5jb3Jwb3JhdGUKPndoYXQg
TWljaGFlbCBkb2VzIGludG8geW91ciB0cmVlIGFuZCBnaXZlIGEgZ29vZCB0ZXN0LiBBbmQgaWYg
d29ya3MgYXMKPmV4cGVjdGVkLCByZWJhc2UgcGF0Y2hlcyBiYXNlZCBvbiBNaWNoYWVsJ3Mgc2Vy
aWVzLgoKSGkgQW5keSwgTWljaGFlbCwKClRoYW5rcyBmb3IgdGhlIG5pY2Ugc29sdXRpb24uCgpJ
IGFscmVhZHkgdGVzdGVkIE1pY2hhZWwncyB2MiBvbiBBbWJhcmVsbGEgQ1Y3NSB3aXRoIGdwaW8t
cGwwNjEKY29udmVydGVkIHRvIHRoZSBuZXcgY3JlYXRlL3JlbW92ZV9pcnFfZG9tYWluIGNvbnRy
YWN0OiB1bmJpbmQvYmluZApzdHJlc3MgYW5kIGdwaW8taGFtbWVyIGJvdGggbG9vayBmaW5lLiBJ
IHdpbGwgcmViYXNlIG91ciBHUElPIHNlcmllcwpvbiB0b3Agb2YgaGlzIG9uY2UgaXQgc2V0dGxl
cy4KCkkgaGFkIHBsYW5uZWQgdG8gcmVwbHkgd2l0aCBhIFRlc3RlZC1ieSwgYnV0IG15IEBhbWJh
cmVsbGEuY29tCmFkZHJlc3MgYXBwZW5kcyBhIGNvbmZpZGVudGlhbGl0eSBmb290ZXIgYnkgZGVm
YXVsdCwgc28gaXQgaXMgbm90CnN1aXRhYmxlIGZvciBsaXN0IG1haWwuIFRoYXQgaXMgd2h5IEkg
YWx3YXlzIHVzZSB0aGlzIEAxNjMuY29tCmFkZHJlc3MgZm9yIHJlcGxpZXMuIEkgYW0gY2hlY2tp
bmcgd2l0aCBJVCB3aGV0aGVyIHRoYXQgY2FuIGJlCnJlbW92ZWQuCgpCZXN0IHJlZ2FyZHMsCkxv
bmcgWmhhbwo=
