Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741147;
	b=xu5BQuYKfEJEz0gLkqagIevV0PDI4IHrJCM9SZQzDcQjuBu3oS3hyx1ZZNJ2bI3fLvZI
	 WWOqK1WzPq9DKbsjNhnBB1ouCE8/UX863NloZIImnejS/2Y2VWQhJYrpsYZQ50G4xrIn5
	 Nw9Mns6r6pf4o60q5MEEVVUy3DS6lLFm2sWcIBVuSIiE+cB59mvZMYqR0hmVacBTYjLjG
	 PtKwyBWKpC06vqemOcp41ZBMIFsqkR84IGWHcDIAG62EoR9cTPmipA63UxRRHTgo8I89j
	 /PQXUWZRG7HP3FZGGkM3u13Ttfq7fq935rox7gGj1t0rbmKudMqwpo4kBz96sMsE4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741147;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=SOAXGeHTqvGrV2fbqYZ9IFBRVo6K0de0qZn+3wbA3y4=;
	b=YesRDDJsUkxqIl1UtZLrEFuU2O1f9fenQesV3BfRhQau8J3+dhRRr599behw4FjEy/eo
	 gMTgvqca60+exyA68QA0HgMuF0v31DCkB7A7I+P3YOl9AKamedRRXhXbUGuPps6foRxP3
	 0Jd7+JjM+Ri/7tW2wwe/t6x1X0Yuv3IiEskVOFWlvDSDVHTCaYwkbU8XHT4bhPk8ZlHkC
	 JarWFKrI0Ol2CTbV63Ds/iJFTc0m11TbJ++jxMZEHO1Q0ZWyUkGAfKj8H5KyzgJfQlfQr
	 HMgQ+TnvO43Sx+N9wF4hiMFVUDAjaPiOuXB+a+IHl22HrPaPsTY2sN5KzvnsRi1BnTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jsxDBW8C;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A99606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jsxDBW8C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797741135; bh=SOAXGeHTqvGrV2fbqYZ9IFBRVo6K0de0qZn+3wbA3y4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=jsxDBW8Cr2BLAjGn6hOgUZbZwf+GJolF1Iq/lkX3cbAJlHxICOGL/hNClVrgr2G9O
	 t2oHwnkS0KqaogwhV/bfYwQ2pXbBj31MTUBRvM/dbHYGKTUgEHKIjGXyiaYXxkRKdF
	 Tv0GQSbJQCIydgezVGnY6vgIOKQRzxJ3BAfrr2G8=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-XMAILINFO: NkQGnmzToUyFP+Jg0w93X5z2qlml6WrnlJBeyONL5LYzsGy4PA8c9UQzFwNl5s
	 JO8HkNKLiBShKZtGorqWzZLgRAVbW+oLcbn7Mm2YZXOAUEjVl5GquxuxrqtroIeAs4p/+VhR5rguf
	 Jlb773MA8MzkaLFKHLTH8IkVybPxZFhs5frr/upR/dJ799LDCKDTLJ9CzFLZcqQWhZ6iCvbDfW1eG
	 JFg6vsf04Qmhx4M2+1yUgYoUiQ/w2uEBOwcEvM5EmYa3xeO2Dq9XpV4KsMxIU9amH8RUNpUhAVKuD
	 MXA1hMe7FjCbRxMDKhNlqF7NS6iUIpkfzM9lNUKFyFTn/+oJkXEQDj/pT3+ytCjpfRp/Jimcoy2cP
	 Kr394S9FhLXFpukT6UJC7pZ7u1StISGkokytd80ucv+3JgJXELiA4hMIv5W5W5hA0RfpcNQRYrA3m
	 3w+QPhVMxuLkaL97mK6KSVvhiw35LZ8usDZMHPqqHtWU/88bVyE+VwFUSh02NtCBg7WnzIGHl/kWL
	 aOV4GPjvEtzV2ZmdJGKB7AOnVJA5bO4JiUhZ3YBcHgrrJ8XfL0bbcO+CuHBJR16P2f13HemUO0vtJ
	 Xgm/mshi9m8M63dAI6zZjW7LrwT7l+XdpaFjy3PZs8G5TtFBefxnQnYReYDsp/7q4mo7JRW7vdrs+
	 /owYjGktKBubXFe4SZgGbjnzZ/56Wbn/9LZ9+Oxjq66Ym3Ucea5rqO+Iu7b96s+hk9Y3ayBLkq2lM
	 wTpVI++omrhddZf6cwIMxCzw18dt+FVp8Xo4oJSMSsPX3fe5wFmiZpV6/dw0gPiuPSfdiRCKgS4vY
	 x+Ld33v0RzJPA7Hf7PqqrIg7aTKMFP0ucjzvO0Eu3Hqd858XWfqK90RuWDjPZeao3I1xF7WNPf5eA
	 /h7mcqp0c1W2ohqY96rz49aKnyndaEV2nD/0Lm/qpBBBxNvr0HpnUs0tGCN+ID0dTA0y7Df/PXdFZ
	 nxB+rnlvgivuPB84G9q2bSn2HG19S94ohSgGPOlQt/NLa4z4TdF8fe96JSOwgn0IuWJT6q4PM2qqm
	 NouiyTEEiCakZDEwb+I1e42Nq3tvpyaLh2/MOnux8zT4AiMUzGLVSeCTNQo1rm5SxDzVLWZk23MIM
	 dIU=
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?c2FzaGlrby1yZXZpZXdz?=" <sashiko-reviews@lists.linux.dev>
Cc: "=?utf-8?B?bGludXgtZ3Bpbw==?=" <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] gpio: rockchip: Add RK3572 support
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Sun, 20 Dec 2026 12:32:14 +0800
X-Priority: 3
Message-ID: <tencent_C0BFB2A62C1A7819B084B41184000EC43507@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
 <20261220-add-board-ok3572-c-gpio-2-v2-2-7a10394f32d8@qq.com>
	<sashiko-outbox-280095@kernel.org>
In-Reply-To: <sashiko-outbox-280095@kernel.org>
X-QQ-mid: xmsezb41-0t1797741134tbmf4h17i

SGksCgo+IERvZXMgYmluZGluZyB0byByb2NrY2hpcCxyazM1NzItZ3Bpby1iYW5rIGxlYXZl
IHBhcmVudCBpbnRlcnJ1cHRzIDEgdGhyb3VnaCAzCj4gdW5oYW5kbGVkPwoKWWVzLiBUaGUg
c2Vjb25kYXJ5IElSUXMgYXJlIHBhcnQgb2YgYW4gb3B0aW9uYWwgaW50ZXJydXB0IGdyb3Vw
aW5nCm1lY2hhbmlzbS4gV2hlbiBhbGwgR1BJTyBpbnRlcnJ1cHRzIGFyZSByb3V0ZWQgdG8g
Z3JvdXAgMCwgbGVhdmluZwp0aGUgc2Vjb25kYXJ5IElSUXMgdW51c2VkIGRvZXMgbm90IGFm
ZmVjdCBub3JtYWwgb3BlcmF0aW9uLgoKVGhpcyBzZXJpZXMgaW1wbGVtZW50cyB0aGUgc3Vi
c2V0IG9mIHRoZSB2ZW5kb3IgZHJpdmVyJ3MgZnVuY3Rpb25hbGl0eQp1c2VkIGJ5IHRoZSBk
ZWZhdWx0IE9LMzU3Mi1DIGNvbmZpZ3VyYXRpb24uIEluIHRoYXQgY29uZmlndXJhdGlvbiwK
dGhlIHZlbmRvciBkcml2ZXIgcmVnaXN0ZXJzIGEgaGFuZGxlciBvbmx5IGZvciB0aGUgcHJp
bWFyeSBJUlEuCgpJIGRvbid0IGN1cnJlbnRseSBuZWVkIHRoZSBzZWNvbmRhcnkgSVJRcyBv
biB0aGUgT0szNTcyLUMsIHNvIHN1cHBvcnQKZm9yIGdyb3VwcyAxIHRocm91Z2ggMyBpcyBv
dXRzaWRlIHRoZSBzY29wZSBvZiB0aGlzIHNlcmllcy4KCj4gU2hvdWxkIHJvY2tjaGlwLHJr
MzU3Mi1ncGlvLWJhbmsgYWxzbyBiZSBhZGRlZCB0byByb2NrY2hpcF9iYW5rX21hdGNoW10g
aW4KPiBkcml2ZXJzL3BpbmN0cmwvcGluY3RybC1yb2NrY2hpcC5jPwoKVGhlIFJLMzU3MiBw
aW5jdHJsIHBhdGNoIFsxXSBhbHJlYWR5IGFkZHMgdGhpcyBlbnRyeS4gSXQncyBpbiB0aGUK
cGluY3RybCBmb3ItbmV4dCBicmFuY2ggYW5kIGlzIG1pc3NpbmcgZnJvbSB0aGUgR1BJTyB0
cmVlIHVzZWQgYXMKdGhlIGJhc2UgZm9yIHRoaXMgc2VyaWVzLgoKWzFdIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAyMi1hZGQtYm9hcmQtb2szNTcyLWMtdjEtOC0wYjBm
ZDg1YTMxZWVAcXEuY29tLwoKQmVzdCByZWdhcmRzLApDdW5oYW8gTHU=

