Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073918;
	b=h517rfeNyuymCOoDBznHxJr8/o5Vr0bY5laAjoegRxRZLOHf7+T+BO9jGYSR9AJHkCpZ
	 Q9EfN3x16XwpbF9je0rQHzcZryWhKHSuLhC281YHWpqTMxMFacGlmeF1PnEXUvDKGmjJO
	 LeiK80WSCW0MVI5FsEIiGgZYTxmregA4H6tWC2M+5LfP4k+z7ozg+827NmOMbQprbhUaR
	 e+y+Xj8T38lVpS4su5kcr6uyrG+J6v2mkhEKCAByN1t64eXsrtSvnf8SX68Cf4fBr6MXp
	 R/xWPkTDpeaCiGfe8Aj9oennTpN5vOwek37WBFPGQLrecszRd1Z1KfZDLn/Q5+FADZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073918;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=;
	b=fWnVQ5Rnbna+HsEBHiXqaTnKwCD7fV02v0fzlD1O0m++uxouPF5ndSR0QinHV8MY34A4
	 gAsviFEVYT6T9HNij1B/qCMLPQbFQ1U+PsqL5r1Wcaz614hXTK//vtKdfgqsgODd1hSvr
	 CZ51E+MkVDnxlT2uLc9M5VMUa3VkaAnPz64jPGhC/jy7ezeM4Rof18JtPx5sw50ki7cq9
	 fHbe1B4VZg4O+r8LGtMeXRFu3ER5i91Hs/mIe/VHPRNqOpQkWPB2lI4Wk3Vgvy9KW+7cc
	 YO7nQuUUVdItsqUk5KIcl3AsD7DeBtZOryp/ADrdGYsGyO/uwgAUs/1vbrQHb4eHaXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUO8Af+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F0606A327
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUO8Af+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD751F00934
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073917;
	bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUO8Af+COyCa32Vf41efNg8wNIcoY9zy3yxbw10Khtzi9Zwt32ugHi62x4Ay/98Rz
	 KrtAGy3xiGs6WBdaEXQlFvDNz6Dll1nGEUUAtBBIJd0HLwixFGTuZ9YqySTS+DJ52e
	 txpRtu0qbSMSauLmwYUaZUaM3oGhSzQOvAxBMOihFnlVihB8+vbq8wPjNIqvtw5Ri2
	 +koZ31a6xLrhZpALu5sKeYmjUU9sSuEDRThK4mUdgV71Wi08sv9EKJVrYN9AhYJ5ly
	 6WlkKigmtvDa9pdBtOX7taZJmZrfLZ9NzAshsFqZKdVjv4BEwCFUE74uBScFCdpmBw
	 YN1AzR6eTIcjg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso10443713e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:25:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHacqYTtfYM+P5DQSVOpK5Xo7d/KUOfJQiZiLtY+sRqlJwws4jcPRngTVlZQU0shQshnVipklQKLUyf@vger.kernel.org
X-Gm-Message-State: APuU4Z88Sn2gZRgDkKKUrJ4dj2KryuEqyFpV3Ly2fckdaAKEgRg10xff
	mC99IG7H6ztEtiXwRzCFoRWIUwXIU3O29njFxnsPjEVQGr7ZVUxcB+ZwRvoqNtUeyUxuxkqS6bJ
	MtMOSzg0jRjfsp2EiMAdrPCoUT1Acspk=
X-Received: by 2002:a05:6512:39cf:b0:5c0:1796:686 with SMTP id
 2adb3069b0e04-5c1bc716f16mr11733216e87.4.1796073916049; Mon, 30 Nov 2026
 13:25:16 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:25:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
X-Gm-Features: Aa3M54rb5gEvpxVZ4iT6I4Po-HIMIPK21CFT8anQR78Hc7rC-KFnMgrVLC6O7YU
Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix bias readback in airoha_pinconf_get()
To: Vikrant Yadav <vikrantyadav4802@gmail.com>, John Crispin <john@phrozen.org>
Cc: lorenzo@kernel.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vikrankt,

On Fri, Oct 23, 2026 at 7:57=E2=80=AFPM Vikrant Yadav
<vikrantyadav4802@gmail.com> wrote:

> In airoha_pinconf_get(), the last branch of bias check
> "else if (pull_up || pull_down)", has no check on the requested
> parameter. It was meant to reject PIN_CONFIG_BIAS_DISABLE when a pull
> is enabled, but it also runs for PIN_CONFIG_BIAS_PULL_UP and
> PIN_CONFIG_BIAS_PULL_DOWN. When the pin really has that pull set, the
> earlier PULL_UP/PULL_DOWN checks do not reject it, so the execution
> reaches this branch, which returns -EINVAL. Reading back a pull-up or
> pull-down therefore always fails.
>
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Patch applied, also looped in John if he has time to take a glance
at it if something would be off.

Yours,
Linus Walleij
