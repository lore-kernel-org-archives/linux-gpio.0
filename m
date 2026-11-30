Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072471;
	b=1r/Cy/Xzj86jMY4U/oXQglRvnhg1Gue0CYLTbhVxbEpTGPXnLB5zqNMJ0PNt/8S2tipv
	 TkTkMr1POb8IKl3Nb5Y9dw2CFDlS69lXjWxtY0cfQi1/CypPQaKeULVeqazYws2Re4bV5
	 OdPgLcxpRorhss8JizTque1ct610aQjhnJG0+1OfhZBwQDgMkn2Kj8oye/HgSjwqmM3LU
	 uwwScv3SvNYYInv+DN/LPW9SSh2QDmnOa7HOqU7WQYQBYFK8yKcpMKr+hVnVXsqf0aG3T
	 CJml8nohvzZbbLQt+hwwIqg+PVWL8DEL3Mlbey+5OpflzOHhhUfOtngmNzxgnmpjsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CDDMQzKyiv8uHnop4SkQn4O5W1RpDpuiSpcvv9Acr6A=;
	b=l8PDDyPw3T0HMFuAE6P1vGaYvzk+Ip/mg5DrU/56Jwvu4zdy2RMzAce6J5YQq5ssEGC9
	 Pj7oVub84Wkqay5r3zmsN3YjbVODb4zEtpnEa4W/2sF3EfrEtUGbQFBcHAos04i8N60/E
	 q1c3Dd7mjBuNtyCE4+1piAyER4NKdGAVej+fCRjsbRA/aQhH5QTg2ZgAX2PavU8mV7SVQ
	 28h5+Q6Wc61ba96XnxBrbYqbfy1DRtnlsVUihrp8jWegieav6umwGOFZ0FJ9dnhJupYAV
	 tbNYeqzXBqWQh222Kdc9ptVXUWuHVEBjy97VAYbvCa5hc6IBglkE2hZSwQgjSNGQM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bnx+EUGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E042606A330
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bnx+EUGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0C61F00899
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072470;
	bh=CDDMQzKyiv8uHnop4SkQn4O5W1RpDpuiSpcvv9Acr6A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Bnx+EUGRjjx+maBgYKDs90lwbGU615wA4GL7gUw2EKtNJCeDqulsKv7zA2eEMfxQi
	 gDXuYGoAiJxCdFb4tclXugusUxw55gamUPZcQznVVP7laFWFMRIOmy35suVCpteMQs
	 +K8yW62/uRyzapJOfH6Rn8c3NCh6m0kFjB+yGxbkYbvUuZKgCakdIP5nRdFHb6TlWA
	 wkI7u3WX2TPLqeohpxYDuFRmziKc6PjumYN1ajAtvMUhFEg47nu6jgrGeU5clSUutw
	 n+P+f9VKXS2bOV+uSP1IDmrUn/7kXKCtiL154L5ReyFWRy+ctJ4KMyyxb3FqeyROFJ
	 CATYGg1CmvBpQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c10dc41270so11361617e87.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:01:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjwYA3zyBK7ggolgB1E2x8QD22DJrilekGAhV/8pn4RAZVd7gDw6TY4tCrytCBZB6ojFvY/v7fdHw+@vger.kernel.org
X-Gm-Message-State: APuU4Z/SxIGME8GEhfaWk3HwFF2r5eGEDDRtQEFyFrEUPaYbCXs9KVGv
	aCv9SiiIfV44DSuis406b8n3YoRQzAa0fMvnW8RtdexeNNGfDNpQmJNO/By0Tmfl4CvDG7H3VqA
	j8VIqrmYD7NOlV0l1auaudCxXFOAnXU8=
X-Received: by 2002:a05:6512:39d4:b0:5c1:57d7:d9f4 with SMTP id
 2adb3069b0e04-5c1bc7b4c5bmr10978701e87.16.1796072469430; Mon, 30 Nov 2026
 13:01:09 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119202909.7363-1-tiwai@suse.de>
In-Reply-To: <20261119202909.7363-1-tiwai@suse.de>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:00:57 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+QkdT6Gi5Uv_fHJfssrZAeM=wb+FytR5sSGLQbnjkuw@mail.gmail.com>
X-Gm-Features: Aa3M54pxOgeMASKao2DVOUx0LCpd7w7bGM7tG70kZOSI5zGNTjOT55fts-bRHP0
Message-ID: <CAD++jLn+QkdT6Gi5Uv_fHJfssrZAeM=wb+FytR5sSGLQbnjkuw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: amd: Correct irq-enable readback poll timeout
To: Takashi Iwai <tiwai@suse.de>, "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
	Linkai Gong <gonglinkai@kylinos.cn>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

On Thu, Nov 19, 2026 at 9:29=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Thinkpad T14s Gen6, I can't wake up from suspend via the power
> button any longer, and the git bisect pointed to the commit
> 44c232e80adc ("pinctrl: amd: add timeout to irq-enable readback").
> At a short glance this commit looked harmless, but the problem was its
> timeout value 1000: supposedly it's meant for 1 second, but
> read_poll_timeout_atomic() takes the argument as usecs, so it's 1 msec
> -- which is way too short.
>
> Correct the poll timeout to 1 second to fix the regression.
>
> Fixes: 44c232e80adc ("pinctrl: amd: add timeout to irq-enable readback")
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

Patch applied for fixes because it seems correct to me.

Mario is a new reviewer of AMD pinctrl patches so looping him
in as well.

Yours,
Linus Walleij
