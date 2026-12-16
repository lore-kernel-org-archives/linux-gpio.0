Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412120;
	b=khnt7Gh0o0Tc6EApILFW+OP465FylCuct81Ka/N9joxwyHqD98z6xQzpKLAmWHtxqenr
	 zeEdtt1an+FDDEPgcQH7ioFaQQndyWjUibca4AgZ6HyDW417NLWy7dWTQh83QFSbZUOWG
	 Sad5VUD+a2/Xq+/d9Jr4ZDxOYgOK/fgoYTU2QFaIjW54b+YXEdqR9L7sBqdaHXeCNUMi4
	 6x2Uq0Y1Wl074QwvgkApI8n1+mzyAHU/8tfiulFrieBqYpi99ykEEebGTCQLXJFUvm27j
	 UNgr2VnsKDfIxhjp1dpH+XnF2BzJoTYMbM+7RzMObIqZujnmqCWX4aqSzpdGhXdpyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412120;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53bDPv00Mp5CJpT4sZp/dMbNXHSFor6hepPpdO3tHpg=;
	b=SIM1tmShwEnTKXKORrzdZORWoMqjbpgGmQuQyeb3eReUJY6wcETqUds9K+nBOcviwSHl
	 sw285J4bRBm6Pua1Vqu8mkpLKakPVcgwVpoK+e9ZvkaKthE1pJka8kVI0/AP3X8aaK7AN
	 CjDxq2PzvH8q7nwpCQ3KkWIjS1P4hr3fVf77TJjZYH0Te4Kol3vbs8BaeROzm/scU0U1Y
	 IvpcgBdXRGGtVEDAnuVuusi4/ompqSZyzNQo2jDDxcpcA4yAky3P7DliZmM7BbY+qWWUo
	 y5P6dY4xtw+kQG/ZsdjKt9DyEatV9nVhmXyfjh2aJCkoi9sBxPHogsw56FgqPi8sWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9wnGbuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFFA606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9wnGbuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AEB1F01565
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412120;
	bh=53bDPv00Mp5CJpT4sZp/dMbNXHSFor6hepPpdO3tHpg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=h9wnGbuB2g5Tr+IoT01YbLs90acIrXlVBkJ9GeeSbKPAfifpknxEOu7oVP7bXoFRH
	 U00Fp2+VIqIcI40KaBz6K4g11UCOCBvHGEBv57Hmek9zGboYqNgmhxAU8vwQY58Vuo
	 b8L4tgxSy8OO6Ei0ybE9eEjqBM1dYez2k39hKx5aZZFkSOy0skZaOBqtY/zmwXyq6H
	 ocjoYnjxpVngZ1QW3uPw+AAyw8IOlTt/MhlfpGw/vvZqd7QyWYtFeQhKw8mnklEY8I
	 +SLWcI6++KqMn2qKS+F43kJqaDKG3oYjAeYe0mkMkaxXWPLyl1dFjeEetgRVj2r2Zu
	 73tJvP82R4sJg==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1550155e87.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:08:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXt1dzwsIykJOBE7XJbaedSEgO95zznTuS8IBUqq2V/ROxC1/hSFWcHm4nsCReD3bjoIcoyUjebqwM@vger.kernel.org
X-Gm-Message-State: AB4q+uFl3b4wn2BcfipJZ9FQUzVqegDRXnNro9lCpAsncqzGaepkOXAv
	rGtE65ZNdga2p7rfz4dz7F69Bn024WCmFF3kagqOe2j8RbuvGAGcBMiJFDUl9i+gwxvnlTAdOdn
	YwOXqMnsPZG/tfbUFGTDfUSNeii4aG0M=
X-Received: by 2002:a05:6512:31d5:b0:5bf:fd1e:1677 with SMTP id
 2adb3069b0e04-5c54bff6ed4mr565043e87.63.1797412119083; Wed, 16 Dec 2026
 01:08:39 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214151840.16672-1-jszhang@kernel.org> <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
 <ayE5H-CRIfVhO5EL@xhacker>
In-Reply-To: <ayE5H-CRIfVhO5EL@xhacker>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:08:26 +0100
X-Gmail-Original-Message-ID: <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>
X-Gm-Features: Aa3M54rgUI9MH-qdr6FzQSKuBzq3gufqRNFdxeaJE3mHsGiJa9pNYXDn0CS1msY
Message-ID: <CAD++jLkiXifE6hu+CBZPY09YazVJaJ7fnJxWB9jp3z4jJxSr=Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
	David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Tue, Dec 15, 2026 at 2:17=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:

> Ref:
> [1] https://lore.kernel.org/linux-arm-kernel/20261204140732.31223-6-jszha=
ng@kernel.org/

Thanks I see now.

> > 2. Can you show me an example of a device tree using this
> > pin control stuff?
>
> Here are they.
>
>     syscon@e5025000 {
>         compatible =3D "syna,sl2610-mcu-syscon", "syscon";
>         reg =3D <0xe5025000 0x1000>;
>         #clock-cells =3D <1>;
>         #reset-cells =3D <1>;
>         clocks =3D <&osc>;
>
>         i2c0-pmux {
>             function =3D "tw0";
>             groups =3D "SM_GPIO12", "SM_GPIO13";
>         };
>     };
>
>     syscon@f7e10000 {
>         compatible =3D "syna,sl2610-soc-syscon", "syscon";
>         reg =3D <0xf7e10000 0x10000>;
>         #clock-cells =3D <1>;
>         #reset-cells =3D <1>;
>         clocks =3D <&osc>;
>
>         i2c2-pmux {
>             function =3D "tw2";
>             groups =3D "GPIO23", "GPIO24";
>             bias-pull-up;
>         };

I see this is part of the bindings in [1].

Since this structure depends on the bindings I need the DT maintainers
to ACK that binding before I can merge the pin control driver.

Yours,
Linus Walleij
