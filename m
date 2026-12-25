Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198172;
	b=sdlJC8n0ewfxH77SiGxqKp46rlkSgu9SO7x5vBKwc1D3R7EjNrf3RfAP0zfqa8YYy/Ir
	 E7dvWUp/569LKwX3xWlJz0/UX+M4sJEXDybY8AwI+HGpAvi9btNjM2apRZ5hqhSh1v5sl
	 u6Hj2J55JOwquaQ3DW3x531tae3p5+vtapYN//qOvZY4WSgtlrCFJGI3h/49Zt1G9EEzz
	 VWdMnBkPEhJ/hlpoMzjZwV7pyPvv/nwTo6qd2MeOuHhcgBkcpB2HfBG1wFAPw7b3+Jzi2
	 O3aVgadN95i6swxrj8iSExwoxzJ733HyrmgW2pF0fojHmlJSI4irrVZm7DuDvlNG4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198172;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=;
	b=nGOBdnC0SdNJf96MbNh38kKGLn37DeME8/YdU8ehUWkVAljBn7gUtw+mfIZtUj1dPBuk
	 O7tcOKAns5kFMr1F0MYjOdWPBiHbpXjVDaGgyuwHUrSaFkiaH19o0A7LH47Qwz3jYveXa
	 q03sJyLdeIaVApnsQNvdvOqyaaHDWH7dZmXnk+wZGF3pPCKZ1xcNQlf5sqONgn+pYChLO
	 BBM9kFL3BlVx3lwT2WWs4YGhrkmR/9JiYGy7waCx84UTNizh/0fiQpH7z/K9chGwqNE/B
	 CKfzA3ktUxX5JrTiGkGzVk2/R83+U3PcpdlCUyhqsXASVE+xDJ4CT7s1G2BjhH+KIGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3442FHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEB606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3442FHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601501F000DC
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 11:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198172;
	bh=1JtALkWlnloE+ifajVgeAu7R4J/Q3zQXnO0RRiSe5hM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U3442FHa4YbTwTkfiaBnT23f1+Wiqo6xu+0QwQWo1rlT26O1iFQaDyojkb7p4f1WX
	 /o0UAmq53jYrAsOvd27opjrvrRwEib/LcopwaoM10DRFSqeLdABofI3BP4tlg4IJLH
	 mT6CDyp14Q2kuUXo1GEnBDvnOVUdBXmzt/r1rZRkKasYL2TxR3zgHxlMuJUsXoyQkb
	 b/nEBTCYEJ4y2bNm3UpsD1BAzqHt0JLMovCwbc2HZMAWMJu5l1ltSn8YxN/2TNL2bD
	 pfdXatHsgCIsJeGvEPQPiMXnH1Zysge1tUc0hU7bAc4aze6SpVpIcXhJGdSVbXdoIR
	 FZm0ZcXzxckTA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so30682601fa.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 03:29:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEJ0K4UVUj9KRWzjqCS+3ZWrKExLUp/Osxnw+wFF/UYhJWM6ra8HfmmMhCg+kC+ncRYIlZukbSzxdk@vger.kernel.org
X-Gm-Message-State: AB4q+uFzG0nRbuto+x9BSy7PjDt1qEgNN22LyqmNo50Kpnz4QfKMZ/QV
	B+h1yKVYqJOPGf5Bso5M/TBRi+707Bhaee8+DUKRRRdKKJjKf3rxTMpGLNft6PZ1DyJi0j3e2Ke
	9N1JPkGxFeyIk0zca4j05Cta+uAvGOvg=
X-Received: by 2002:a05:6512:158d:b0:5c5:819c:e843 with SMTP id
 2adb3069b0e04-5c5a3f1b29cmr2834451e87.53.1798198171121; Fri, 25 Dec 2026
 03:29:31 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220061151.1717174-1-liuc63@xiaopeng.com>
In-Reply-To: <20261220061151.1717174-1-liuc63@xiaopeng.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 25 Dec 2026 12:29:19 +0100
X-Gmail-Original-Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovf85QAKxt7d8QUg_MUROjLyqxggiEZkwnfdmwuwLjik1GcfuImL_zwGI
Message-ID: <CAD++jL=xaiopxOvcQ2smSB26ZLnn4n_tDP8_913F8UL27vQLqQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: reject an ill-formed port range
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	Lin Qiaojie <linqj@xiaopeng.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Lars Povlsen <lars.povlsen@microchip.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liu,

thanks for your patch!

On Sun, Dec 20, 2026 at 7:12=E2=80=AFAM Liu Chao <liuc63@xiaopeng.com> wrot=
e:

> microchip_sgpio_get_ports() validates every range it reads from the devic=
e
> tree and then folds it into the mask of the ports:
>
>     if (start > end || end >=3D SGPIO_BITS_PER_WORD) {
>             dev_err(dev, "Ill-formed port-range [%d:%d]\n",
>                     start, end);
>     }
>     priv->ports |=3D GENMASK(end, start);
>
> The error is only reported. With end past the width of the word GENMASK()
> shifts by more than the width of the operand, and the resulting mask no
> longer describes any port of the device.
>
> Reject the range instead of using it.
>
> Fixes: 7e5ea974e61c ("pinctrl: pinctrl-microchip-sgpio: Add pinctrl drive=
r for Microsemi Serial GPIO")
> Cc: stable@vger.kernel.org

It's certainly not that serious. Tell your agent to be more
conservative in slapping
on stable tags to stuff.

> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

This patch is a bit overzealous, I won't apply it until I get confirmation
from the Microchip people that this is something they want in their driver.

Yours,
Linus Walleij
