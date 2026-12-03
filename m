Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306483;
	b=CiN3LMpECK5oRejqJ01k/JD4FB9GcnydK6O10vF0B8amNmJUGVtabL41wgtS4Q1yI5xk
	 OI90MMf1TArzBojhxvgD2dvFp74zHCf2yMadpODIVxeKhEdVxA3UVq0bh8Fsp1tqhftz4
	 Pt/Nv86pwpIdWILn/Fs4lDGxSSgf/YllskXhyOeZocf9dYpDQdOezuvUvUK0NQUW0ovi/
	 M3E2k/9w09oSbzyL6PdCsoP7xSHQWE82TRFPiO9rNlvgD/ylkVQEdk6Tz0vdGMc6+X5Lp
	 VSuCe/5KU/aw3cy9hYZRDJD2Dsgp/pfMwEsV+2EHqCUdxrgrtVW7ALFN+nh+jLVGzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306483;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aFu0UmYQXUJe2HFrol27ke31atGCVCSLivACaiSCf3w=;
	b=qNSshqHaW3IsHnrL6Srwa9/xo7A09F8z/ut96h+W+Mtk1nh/F1JmK4IGjbHMLEF3iGPe
	 LcApWbcyaCsbgE712gustgKiKHFC8/Sc1ddaef9Pj0cZNN0sHbzJ1UdsavWliyUBOzj/5
	 WTDh9nd5pxgtf5lpmZodadl12ljQVxiw6vKbtpJ+MxMhw9a+60QWwWOOKT7DHt5v7NMUA
	 7+oBEI+hB+ZuzXIBxe9oWEwB6HANA65fYm7IT8aiykdrZMrodWFhxMEVLWAFl+Srio9kX
	 94jkr+03wU5TjrIAdhVB0dD4uPowDCZJzaXNix3gDjMnLzLKCfY6rr7DA1FGUpB8TYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ajC06Mby;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1E3606A322;
	Thu,  3 Dec 2026 14:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ajC06Mby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796306480;
	bh=DLaCEPihY7bZfgAHZNGK+0YZPT3/JEySQovA7wEuwmg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ajC06MbyRDBGCKHF1jErJVEG6xem7001j6EnHlp/JZTtyqEEPMadiati1dur2AXp0
	 +KW5sDVQ7gbhX1UqsHDprG6KL94r3Gegrrw8HibCuyGs0o/RFtiY4afboZsid0VK55
	 h0r3sxwK4vGzMxBynYapFPv/tuIuEs6ebhtlFDca5BvETeTTE3kllrtcT0zfacv774
	 TGN09j9GqYCzmWpenYGVNcT7Tl17iusbZwWHiA4eo4bywDFz3PI/Mz4lSVJTSOugfm
	 xkt6a/jsl9XNu0PFGTVDEQZzxKkHfGz+HYzcgnWxI76URA/mkF25MFFpbyIm2J0Jah
	 K1ljBcPCzwWmg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0393217E0192;
	Thu, 03 Dec 2026 15:01:19 +0100 (CET)
Message-ID: <17e4b779-e447-4e99-b7a2-2f7ba63efa4d@collabora.com>
Date: Thu, 3 Dec 2026 15:01:19 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pinctrl: mediatek: support PCIe on MT8196 pins
 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Sean Wang <sean.wang@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 14:05, Arnaud Ferraris wrote:
> Pins 169 to 171 can be used for PCIe port 0 when selecting alternate
> mode 6, support this configuration as used on the Genio Pro 5100 EVK.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

