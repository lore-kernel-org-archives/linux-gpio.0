Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937005;
	b=1kdftsJqMWKdor8sBK1fPLywliU5077UkqIMkNSE+hx9SaTSPojs+kUJlXJbXoYEScZ8
	 AuRcoVH01EliLPPXXoWHi8xPVTIOKNLKDq0yHrG8ebRlnkVZyewg66eGciNZSApjBH70m
	 J5T/30QkWOVJG0IYjTs81Z82bsrMDSWXDXFmtl+XqBHLowYohVEWnk4+kS2MTeBEeoQZu
	 riFl4Qbuz6rX5EPUHcSiaDabrWCgHx0km6e2j0gON48nZuN2T/B8pECNzP99zcREshuri
	 Q4Qv5OjWJ8/nmz7NEmj6lKFI1cNSmexre8ovDGqHrWfpkrTFXLIH/A7E8PK7Svdnj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937005;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	b=iIuIGSJy0bNhn3a9Waw2Tf36Tw07hPNz0LgQMni75acTXAttWc7vyT3nZGk4gX+FZ5RE
	 lCjiOeVUGY47+TijYEutKI5McecjysfglisPbEribAG+KFAmVfyto5qL5HW2IfV8zYTXc
	 wOObZ/1bAh+7z6mYbdSiBukFhBl8IixVLf25WfIKpDkzqR3DnpNNnNZCUtdrKmhPOqv6X
	 qKWpnrrZFGvFXg4YN8sOfnR0ey5G0kQTP48ecW5mbRsVVNgHO6C14UXNzElbUCmaRGq9u
	 wYnNOXz3pglE2xKkigQjxqLA0hvGtvkg/tHP2IzrmK1qXgqX25f8RKdd/ZQii4tKNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K+gY/lud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC004606A330
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+gY/lud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52041F0092B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937004;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K+gY/lud6QaKH20b0JDf2bT/tGKrnnggsuZoPLOm+Lm3sCKah2xG1cc++ahP4lrDv
	 wE1Lfcu1MhCBJz7wOMUBdfRYh+Zkpda7zCld/n2q41blp4tGSfFImqoO+C/Hdc6cpl
	 YEKTRa9ew8TxD93GzROI1XrxBxSJlTfZ98FGzeEfOhZS0XOUkD1awdMgknxINM+0aT
	 gC2kK5pLP2Ym7QgGb0ZW8fCdY5kpIfRvEfXXqafH5w3B1VRy7JZfy2XnRnaNAo57/+
	 EWFCyN9I1pr8MRk1GYO0Y7GhGJZqRrx3rxZdOKYQXwio1DgREz0Kyg8yRtng8czzUA
	 BJJVM7IEopq5g==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso170834e87.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:10:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEz5PHMfZmxqgSqnKs4awSyANypBpt+I7/PcM0FwdkjbGhbtiWTtWJCaJKMzd+c2o6sBmQbOUbo1YQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF6c5tD8lEhXL+Lg2l0pW9mEPfUZjPcJkX+GxWlBvo3y2H3F0qI
	LtDcHcrkMY8f4jPxADiMkfHYa6FTgbtSuuXrSFOcdJySCKgGKdEesqe72rJiIt96YSmGJYjodXi
	rMnoghM3ZTVh+B1NJMJab0fZgLQTFRmg=
X-Received: by 2002:a05:6512:b9a:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c505536404mr98691e87.42.1796937003496; Thu, 10 Dec 2026
 13:10:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124100746.3887616-1-john@phrozen.org>
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:09:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
X-Gm-Features: Aa3M54qw9F0ouK1_T4rPeaES9Hk6mkJpV-1IKvvpFfXZpSGslo7sKRLY7W4y_Sw
Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
	zhengping.zhang@airoha.com, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:07=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
>
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
>
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>

Patch applied!

Yours,
Linus Walleij
