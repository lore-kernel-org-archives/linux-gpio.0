Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911844;
	b=RcMDPSnTNWHoHgACKZANKebSZN98yFoKqsvSi1D18TiPAuMZCRlGoXfLTj/a4u3tyHPr
	 huVaZOJt7BJqmxi+VqjlQBhiYnUGhRw3si1w8YJ0sfSm/jV1jZevtUmu1mXHH6V358ODQ
	 KICJFSNrgLRo2n3ybIJkqzDr8LHOTBTkFuLSvc2H+Z/Ua6fhK0N/rvFJh8NKN1oAHa2m/
	 vcdUgowsroRsgcGkul2+wkeTT9OOAkaMlS6IsYaA4ckf5TeEjOaaSyiauQb7b2lb15iwi
	 4LaRF2o4HhAgTAK/+BOQJxi3bskE/sywd/jNIcO/MxflPA1sSxeoqtzwNrXQeWLoU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911844;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	b=DSKUGXnmgCjixInYyQVqzcUJMF3jhKpkLFk3BWrD1Xv60NrJ6dTe4K5wKC0sD2MQmPmJ
	 60YA/3PZdf6DEQg5QYVgwqY5pFuTyZhQkGABGKUqjX7ycfjF7NXRFLGTFZ/qYKFblgECJ
	 IXcyTS/R9dl8pHlJHbTBqI1usIflCi4YjeebEKCyoJhx46K3cZxo7YL5Ogo4dpj8yjf2n
	 I45oOhBV5dI3xxeV/wZmbxbYKhNQuD57aw6btgLrYthiDQpuPJCf/A2Q7zZ5UqGbL7oIw
	 P9pVyoMHSWVuHb5pBJ78ockeQQYiEainkqLIMcaqszIraARXkBcDwEqVFSreiCM7VqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC5D606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F25F1F00A15
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911844;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mTqo7HIGBt/YjA0NzDxGVk50XAYQ7Rmw5reDnq6zY4h8XYqmxvNIRC/plwNTUl+cr
	 ofouyi729mPVCGmetPQwziZEtUEApIWTwc4z9DvN70xI0Q/XVNcQ81b6c9Fnc7LkhS
	 9wI0ArfowLJgVx0sbf332rb8j4R49Ny3k7/O9fx4ArkPblN7blvfm5u+KVthQXBMib
	 NFKUPeKBIrFh6e/dWxlBozeJzheOoF7bGk01tuzl4y9/zUol2lqQgQ6m6lKPT5J9v1
	 I4neMRDdqu4lIXa0y8KvdMpDX7AYkqUaC1gzh5ZBLtE5akSg43E+1wTQ1aCknCeSY+
	 KPwQwnrMyTJJg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1331179e87.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErECpn4bBfkuKmqfeJOxO9JqTdm79JlGduaj68S61XiOpZEAiIq7XX5qOT5J5BND2TlAiGSr/sKomeND@vger.kernel.org
X-Gm-Message-State: AB4q+uEW202howrJ1uyBtnqiNpe/9fT4ZL90IUPBMee7b0aW1J500/Lv
	CsyPSKwrlQsFFA93B6797/O6mAYL+Gk7EKDmH2qF69kdXYRYnthvgZp8NsaLjsQx16WWG1bVJRS
	nZtVJ2Mqs9LRPKhXDr1//eSYDtNunMvw=
X-Received: by 2002:a05:6512:1103:b0:5c3:4a63:c4ac with SMTP id
 2adb3069b0e04-5c3b4bc6759mr1624976e87.21.1796911843163; Thu, 10 Dec 2026
 06:10:43 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com> <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:10:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
X-Gm-Features: Aa3M54oX9x7krPdnMSDLI_cZQDZM879mEYw1Ix6l6EiptOp4S-weesZgfFOiIOo
Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
Subject: Re: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:05=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:

> GPIOs 169 to 171 can also be used for PCI-Express using function 6.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

This patch 2/2 applied to the pinctrl tree.

Yours,
Linus Walleij
