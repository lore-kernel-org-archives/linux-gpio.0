Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998171;
	b=3q20hX8oh0awmnCJCwrObGcMOoT+hNO0dsb9XGuWI0sEOR+gBy7eEN1wB8eA/nQ6jtGT
	 qe5ASiRzT5N8NIhYBIyON8hRgaOnq7Y/Du/WiO+IMIU0l4v6YQNycFRBgAjAs1mBb0owc
	 R4Z4ySYxL+N8j5QPnU+MlfGJJkkW0ml0qKU5BpbdE5nQXWBjLKU1d4kEF9dzwRq+JWuMC
	 bCqJtQPuQVH9kKHL3jjP3WQ7Wyy68JVwAvQdQjalaLqlhB8Sr3W57WqrgUoBrcca8wKUO
	 +7TDZuJqhTfpjIN5shZSkJq3XdOqu+BN/E21J6vX6rMzadArcodCyXk1Fg+ld6bdF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998171;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	b=OKP2xuqEd2L8VlxEIwdXraxSXN+OcWAHFZEAmLg3ezqIBODqJxUPYJheB70YDd1MDvM9
	 GGz+BP9Ny0bWFuVnHvfzTcJTWYTXT4reqIPYunkcH6soRhLz92YTQY4Wv04h7TPnVJfIA
	 kkkQX0Me/SGWDe7e7MMBAcvqdXKKQKaiJ8ETlQ+iCr2IQTXlLM6k3er+XsTueLQr6zPfa
	 UbQgLQuQSQT67GVAVzK3SbRQORsyOgvqKkN11hJTOODjqJjIYG9ZRhyPqNR/CKo9G1cNw
	 nS4w6RHTEZJ0eb4Gwz7s+BRqZqE870JClT+U41xhNj6+5AMafCQYK79xNQlACCtngmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348B1606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2DF91F00A1A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998170;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GZb5azviC05MP/Iguw/haCXXeQ1jMfwNlkQcmylbM+hQ0kM+VT/5puo8BqECsWDBe
	 8v9FMVzgoHXHCLPJ/yd6IvRSXpvJwMFz/Wswkt/gJLWzZVnYnGfwFAwNYyCCkcf2Ot
	 ER4YfXG+viOQb6ndfkCbC2xhkNVJziyA1vGLREBPBrVEZzEFtlQWZe/LCPOAQA5N0i
	 nlVImZDKgdwfs4xN0Wfx0mBELa2arO2C1OtfVMZbST88oAovxhwuLRIdQC5dMOUrC7
	 JQ792xxP/rstyrsBedvsGFU4XdPFpeBZhLEYc7GXmRA/lpg6+DflNlM5wKqdEl5Vfr
	 R577MHddcWiFw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so7490081fa.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFe/1wWKpPMjI1QiQsEt4ZvQrUtg2J+eJCNjJGFBNWKPKutmtWrMyEDX4FiXcAJJ8lTp8vFtIpu8AG@vger.kernel.org
X-Gm-Message-State: AB4q+uE1xLQIuuVKlgwPmOixhc7wUN8zAB1gj2y7ZSO9caiISpQoc12s
	hUrnapxt6d9hbv+uwzHck4KExB9x1nFhYbcoy9NrPlmnr32dQF5Amznn8Ny+m7C/94GJn1h2GPK
	ecTsiA2sHzPcMbXgKn+udeXul5zPW9vw=
X-Received: by 2002:a05:6512:3c92:b0:5c3:ab7f:4bc2 with SMTP id
 2adb3069b0e04-5c50555f237mr731706e87.55.1796998169420; Fri, 11 Dec 2026
 06:09:29 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:09:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
X-Gm-Features: Aa3M54rcyvUCvU0tsgC2kVVNYJmK2h_LbpmnuPw6luWUxvhDE60m22MbD24KscA
Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
Subject: Re: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Fred-WY.Chen@mediatek.com, Arnab.Layek@mediatek.com, 
	linux-gpio@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shubham,

thanks for your patch!

First: look into what Andr=C3=A9 said: split up the patch it is way too big=
.

I have some overall comment as well:

On Mon, Nov 30, 2026 at 3:21=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.

Is there a version of these SoC:s that do *not* have ACPI support
so the drivers should actually have device tree bindings and
.compatible fallbacks for that as well?

Yours,
Linus Walleij
