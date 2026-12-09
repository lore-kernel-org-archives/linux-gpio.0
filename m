Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820995;
	b=aAF7IV0Or2JZJHnfN3r1jZNKbThUh2U/oCeYPmBmMC4cvU8GcavqunKXTrVXYdnVVC1S
	 EgbCYcI0TXI9+UaD+Ui+VX6yAP84+Vu7NJubm4DlK2xPQj6+0PB6QVJFQhw7AL+fkOdSz
	 Y4spNfvK3piO58Ga83Yy2u6Vd+h3wmqdVPQ6r+xeTdBi+HG3YBDiRi1u/+50icJXT6lEn
	 YPUFNH1tFI5L4uV9zW5QnOS2oopR7yDHMN+GOEVt/pfg31EdR5cfmqdKFBtbxVhLz67RM
	 hkJ5dfxbxl9ZK1QZKiFOU32oDUrn4FAZSLFEH6sAZUUwhofWDe8BGzaC9bsDPrN+atg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820995;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=r+nS9nJPH7kutHYVOBDJT6328BO2p5v6jhv09QmHFStW9y3ZqtX5Xqzn5BMgzlx7v+uK
	 yrWxAbM6qykMJmtytiLFbGHinVaDvOmc5+F9hHXCbQBTqDGofEbGSFUwfCzEEBReqxVdl
	 h4STiqnGhzThAIzBAxo1RpmSnS38Ej6OUbNRDVRYgbcQYmgf8M2gDDzfLV0AN0Jx/YE7d
	 nLhgnMt3IaphFy6XSDJdfxGSo/8OmMmjSvsYnG6+SQ40WCCgb6khJqkm6+KRJ+1l48hZ+
	 lU4u/zSf+LiAudYPrMkRHV6qBlm6FD3wmCuBm57X2WX3vP2UOAFZ6ZKnJD4X6n+SNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8F1606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 12:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so611643e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 04:56:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820993; x=1797425793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=0AxgLZD1XZZYdbyqAGMxEY3Yg+VZ89gUA/bAaxag8WraC2zo4UsZjaW585Cgtf2ce/
         BQ4phcIXtNzd1m7YhNOnl6RtIdTmR2Io3oCbeffCvhZYNca5qz4zeyr3CjcVQIXoGASa
         xt9cQB10OT8s6ZSNC95jVghgQr0gquTjSAL0FRFQ+vbit8MznECeNuq/A+rWaY40vRI9
         3zUVAO1Kq/nNZkBITYBS1n3xpY0ms87yrp6ZXLLpIj0PzBT1liFBNN6f8qjSsdrHoyqk
         UNKpMsIS93ls82NI+okIGHpsyl1tDqazyOqcYKg9zTNoaXgfrITGilgbZvujg7Qd3iMF
         HFkA==
X-Forwarded-Encrypted: i=1; AL+hErE/4F2awJ4J6CekWJwqGdmLh7GS3lo9b6rPktBZbD1KM697kSaqL5l/eNG4qzpTorQCsZ1c6LFjt5Iy@vger.kernel.org
X-Gm-Message-State: AB4q+uHvGWEXU/zH9mePWIWtZpVxdiR/rkKVZ1Y0bJvqGsVQeVmvtG0y
	Csnk4Lgzx729MdWpKqWPS0chd3dYMX53RQdr0KRMvr9yZQbJ4Zti+U5Ts0VYITFC
X-Gm-Gg: AZFdTZdirLWtbyMvdRR9RzlxARukIS3nLCHK2YKu1e1cm3Pdlb1QGhZPAgfIsS69Srd
	65IWEcef/cMDuh0BBkiEn9qPGUt90dB8s62lWJy4x61p/ZfTuJdZRAmLWVkIiu1RbdKcDc3oo78
	2g21qcIl9Ie9XwC5/q7++REA/L9RKcwGX/zZxr80IsX3dYyLZA0CzywEq41dxtGS30w65OxrXV4
	SK4i0Gl0KfzWx0C88LbYYYSrMHaJJsRwh2uU99WBhvyT+8PKN35FN5hUa2F0yP/geMTjEn66LeM
	bWX3RelCI3fnKfI1rX4QczYBIZEe/V4wssPYymTmDr0Xab6H1GKjaV5nt2aUoGrFYafkD77YAWF
	bsmnD4nlyNHpD73Nouox/ZkNGovjcVcK5Tz53kysKu1hc7rBQlgG5BFqx6A9sMTFanrjG5f6AA3
	KzRlNlQdSVeoUoRtdf6G0QzDmDLU9GnIE1TAh9dnukpTFjeHEjgdBBexgA515X8vnYgscO1UfMv
	1xnAuHEpVuCAemMsnfzf9hwOcc32qplzQ3/6tN/4BNCDkEyHZM9iKkAFJVSozM4ND9DjB6VH0ke
	6EWZy7F3UNem0KN5jK13czVKc3o7ydZ65CspBVBrnHHl4NzE3Rk3p8+0QyCo8G4fag==
X-Received: by 2002:a05:6122:1354:b0:5f0:1641:3a7b with SMTP id 71dfb90a1353d-5f053314581mr838511e0c.11.1796820993598;
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053050cd0sm721958e0c.10.2026.12.09.04.56.33
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc53938a8fso490595137.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 04:56:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGH1MDpC73ccfutUcEQc/F94ffZjcWwO6lKaLOvMAeaoZHZqUAYoK2RRhLI/vXgACc91h8glM6OYZaU@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
