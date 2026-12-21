Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853174;
	b=TYWm8oKn4TfjIw1sCBk6/UmGGRUU7zi3PPq5yZ7s8GrKBHsrvYfCPfSVDHjGiLL9D2QE
	 Dbw1PGJWSGVuvNLvWI98EDecw59rdfkXMsLvQYxCi4Z0ubTHiQzNb5W0h47cSgUFpUjcS
	 ySBznlJj/Jrx/M6GWy6mgBbdvCEl5U4hVCwLDV5nFtx+FVsTd18ZcsVEP3bBXOxy24zlC
	 6N/OxXJdzIbiRx8p9O4Vkx7MgPMR8i/I7kn90yYz7lFrReHcWw4rDojEgxnxTmg3tU76P
	 ck6zJf8TdPK4zAm9sHIBk+tJqRn9BwMQ5tCJG0X/We9eQg7iI/NG1iha4DSSpsaH4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853174;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nP3C7jFStM9XX2M01JnMhsR1oXxwJLDo5kbiAsqJx0c=;
	b=BQyWZXTIAl0pwiN2WUJ9vzH9SPAG6fCbqhRfJvPIvfnfQTXEjRGbS2pMSJkvhTgp600J
	 mq8NCydWETHwKX5wHwoB3vM+HH1hOP2ezM8N0JHAazl+qad+SHB7bBy7UDIr1rOkKFsPM
	 DLlx0yMc8AX8IV6HC6lWPGDtHUun/Z2jWL6Og66XDHf3Rma0tXE3tXpMdiiklzQx/B74C
	 COKcaIFprYm/gXLY5pvvpfU/Aaiqns//2r0WVbpR2aDdSnZVJuMCu5N0iZVEMhlZhPgMj
	 Dz7mriT3dQF0fitScnCwo4mapnatl30uJ2vEa/6WMYY5mIw8utf0jGE/w0W7b2tny4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L+vxvr6c;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C78D606A337;
	Mon, 21 Dec 2026 11:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C78D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L+vxvr6c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853171;
	bh=OEO/1RDpdI5hVuVnKgTkcIie19H+EsLsZlQi4mGwTIs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L+vxvr6cdGak2dRWc7SxduRs1qmB6f3l92jjNul3ddPLVfwIVdTVN18um1LjoWria
	 luARLhpXvsoKwXPKqiYFOPQA0X8WTF+49MYduR+HT9LSSeov7Z2u76fVuuq50Ty7EG
	 V6NycTYsHjakcwWTsZhddwLQSYsjofq8cttJoK/2gP4b+hkaBtAfMngG42TxuGBLck
	 bM6TSN+WG9QWRK95Baf4lEbfnonZf5xazzfOTXuwovkmdgyhj1ZqFib+wLh1nArorO
	 sclSgJvtqO9HsCbXT+oYcljY+oFELZmx6A/wZHyDZ75p1ydDQ/jNB9PpjzztVAqvnF
	 rtfoD+E3Wledg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5129217E034F;
	Mon, 21 Dec 2026 12:39:31 +0100 (CET)
Message-ID: <bb0fefec-3adb-4cb9-a67f-dd7a76387d97@collabora.com>
Date: Mon, 21 Dec 2026 12:39:31 +0100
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
Subject: Re: [PATCH 0/2] pinctrl: mediatek: add mt6768 support
To: rva333@protonmail.com, Sean Wang <sean.wang@kernel.org>,
 Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij
 <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:03, Roman Vivchar via B4 Relay wrote:
> This patch series adds support for the mt6768 pin controller. It was
> tested on a wide range of pins on Xiaomi Redmi Note 9 and Realme C3
> with no failures.
> 
> Based on next-20261215 tag.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Series is

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

