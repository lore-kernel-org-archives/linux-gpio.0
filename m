Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=eQbwYiZwlAPViWRJsJrUljXFwlq1uF6zgruumx987DK4pbrEBIlONEVjGLqVxZC+JJMX
	 MvmnqVYWrGuuF/9Y872nxfjm/wzLDfTTLLmL32nESDT3kNehG2FbwBXTaNaBj7+xrWNGC
	 54xzpsd4MEdfAwnlgylhhW9P5acBp8URBSpnbm8o6TwYVohIF8WGcd3l0G7KvGSUIceCE
	 +gl/lqO06HvBOLTipx4Ams/K+2vZqbDSjxkvGxL6695+kefhiKDH0UTkeZovj11tbanuc
	 BK/zXEqrVoypEj6E7JTe9Htweo7i/mSeiepNqpRrWPcSnpwOXgdptCVYJOMnk/7AiFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
	b=EwFQbhHG2extEXV7XXtqwki00/2ez4GzK39vqVR1Cu2Kb9VK43djAUdz1LI/+Ifwi9O0
	 Jd7Dx7FkEXHHKUpeZjGtKaM1ojL+Hq9L8Isp4YzE8hLWZef0USaw6KSPAGkLVVopGqrPk
	 rtNqefnymUf0NN6dzQ+9Tr4ZWQE2ufZgFgBWI/guRlg/fQGTXet4bbc17FiC0PgFOOw2W
	 bHxJlqv3qxtWLr5YEIpGE4312IZH8FZhRgC8uBrL62J1vPGABdhlQq13s1qRMHRNSt6TG
	 NE5TkOm6CkFRmLJmJeLoTo9H88qEOohGiXaL6XwzO+OP5VYROGzk5QU81S1sQpIqusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JZbZVTEi;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7106606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7106606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JZbZVTEi
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so130449a91.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796803368; x=1797408168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=JZbZVTEi3M/MzhV7Of2q9R3YJSAf74MMMMNGxPPMzjGfJL+OUrkbIzLwiQ3RiPuj3t
         ZnHQlrmr01CgmMJ8ELK16/665EQ4onf7C8lUXHzVWdWeIsd9aRMMPFasWa/jqSpZWxUV
         xOfD3GSAiyBoBgbxysOI6Q1QRnDuOxRZS55Y5vr9Exdu7VE7NIAsRxPCm1jBAuofgiQ2
         8zT4um8of3W2G1uroMOOUd60i4Y5V8RdV8Gx2PC0Y/AWU2EiAX7ONW4DuSK09NuxXGRc
         8ZMmDrp0GNRZQ7eWtRoBd5glTzYGM46NQrD6Pp2Suku9bFOve+gLkyMEulSiU5qN3TR1
         gG1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803368; x=1797408168;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=zt4gPNFEHdLO00VUWJbqSN0Sbe79r8G3F7o5JWfvwhxexqF/Ih8vmmGvtruQBAM2yP
         H/qRqOExWp+rUvSUDZJqjnsYgtwNIxcW18UjY1yxVpLGzX4zvlPH3vfFQVFdRVIQJgZ9
         q84I9lgZs0GNQ3cubWiMD0asG6+SqBRoD8WFEGsFJNq9O2XYxRQpO8SvD13LCgbZWCEB
         IKlxuhJNl3tWIQleRcufpdZlwYHquCQFYbF99nj98Vmj2daIDRGjG/0iixDw6DiJssLA
         Mmg7/JVe9qBbeVPXz3NDR4opNlvdlcEPI8badhCu3yaA0J7IWf9LzoydKFHVtKofGZCj
         qUWg==
X-Forwarded-Encrypted: i=1; AL+hErGFRXdU/eQUAlv1/8KjRSL1VREHYQZxWTenk5rRsomXFFaX3MCYOaUZTDJUnjNgW/pUFLL9Ow16UZmv@vger.kernel.org
X-Gm-Message-State: AB4q+uETBIakIewia1KXaYWrh0PvRRc87K7W6cwSwFW+4/fO04Ubybk3
	yXQSbd/ammeVVDlBAy89efFz9F0iIDAPx/tpXY3YEh1WVu4NF0qbhNGbfDhqCEN92IhCHwi1SdN
	osiPgbeHbroc+Fg==
X-Gm-Gg: AZFdTZdqfZvwdWFpHWW3f9BGDZLZzWZ73OT78TUSd0x80990wa7oM/51MWJlUrUOuV6
	AQKYJq72Ci1aPpQFZDJWzEhWMc7dLj/xf+rRgZ/6Z3JK1+2u7ZYHu/oq05XPWXmJCXwWgx3Kwj+
	ESzJpm9qr7SYzuZLP7q5J6AECIMI3kV69i84/U8E5UAPW0AkSCSSkgZEneXAPMdFBuRPBtfQOdn
	VB3n4SNt8jYy1wjoU/3CNvmz9SRP4IbV8AW7UkKgVIM0hA0jJKx0gjKp/qzmsacvuHs6JMBjRsb
	RfUWB61b94qz6ZvdQHMjXAzMhKIHySGcJtoYHcddofX/47xJqEGHgwWYMBcXLTG7iZ83efcqXto
	poTIwRIUqcIFKHAgDx96TDe7SBsqftfW/eb4PFX20DarQXLfm8Qc+TDjY/uXb1ZCaQycNpGCohx
	nvJzauE9V6IWs4NaVY25DQPXWgrG6pgg+wMxKNHoZZZ52dZGyK8DyIw3ZCvSfmx1FjP99iau98M
	twCyBQOZT17VegaZogTcecLoq+zmTIBrcnz6CzAKGtXrgI/kzkEoL2Nt4B/0qk9vqJlL3of0Ob2
	nnrwwvftQWOg970EypiD7sDGIgBVj4m84077rtFQ7n51jXkRK2+8OVPwqhOfeo0D8bSuiSHa/0Y
	W2pxYEsiqzxznfC2iXNTreN3QDQIEOXecpLDbzSJk
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr2337923a91.62.1796803368094;
        Wed, 09 Dec 2026 00:02:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8733fc8b9sm1225639a91.2.2026.12.09.00.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:02:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  9 Dec 2026 15:02:41 +0700
Message-ID: <20261209080241.628879-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel.

That is true of defconfig, but not of kernels built without ARCH_QCOM
and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
BeagleY-AI, and a 7.4 one does not. For those kernels this is a
regression in 7.4.

Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
with the basic approach; 2/2 does what Johan suggested, dropping
generic_subclass so that the driver's probe can defer before the
device is configured; Sashiko found no issues; I have been running it
for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
not been reviewed by a USB developer, and USB is not my area of
expertise.

Bartosz and Catalin would rather not revert, Arnd has not commented,
and Greg offered, as a fallback, to take the onboard_usb_dev fix for
-final. But nothing is queued yet, neither the revert nor the fix.
Thorsten, could you help get a decision?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
