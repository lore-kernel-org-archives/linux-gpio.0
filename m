Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074163;
	b=n4JunDzkGmpX2CRn0Cdw3rYsLC7XcFQDeHQA0Ayv099IXLpPYHI5iA642n79RnVZGyWk
	 j08/KsZnQ4r2BHDPOM0ASu288kBhXeEKGMApdYKLzbY1kdjTQUK+4wrEYZys4efituwSZ
	 zJoU+4nhXOEwUHtFOxEjmgSfh4e7Ls+R3kZ+7YN8zKUI8LbDK8y70cD2x1RdDtJEjI4ST
	 fVMJIHmNFDIypWqjC+8oczK11P9iEUCFUQ+cw5S4UcCS/RY4wjdwC/ODzTTPz/skzEEhI
	 x+5llg2ikDsTU/6H3yswJJWbFDvUqxgZDG0IfJsEfNw8Y2+nnZJYU1uZRV11CKFTdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074163;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yui2kVdCpkRdqE6onv8lwNNaERGQvAD7mJfqIHXeN3g=;
	b=QuR9fR0B1s/HoIlMo9PEngTPqcLXEOK+AUVPO+nTFuqYSO9qu1SoITvBHU1aqnkTsaRB
	 P4L3bVc0uUY2LC7Eu2oXiHd/9PJknhcA5tuCTueICyQaiwDmCxZ15rMEW3LBueCMTOz30
	 L8yuLpWVd51uH1pokBgs+PCqZVbCcF3KvVb+hcaTofw+7UeGQNq6Btiw3Rlzkrzrm+cCC
	 rdo0apENuHYxEUBs8Uyi4wd+oQ6b5nA3HnMCtiM9SRPtsBxv4gBVLONUl0ajGqWvOyUi7
	 aq4Z889FwN0lIzcBggkj26Lus8edzGH3w0ocqUqk/hVvkgcwfViWu6q1ynwyjCR+8GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgUVrRw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69A5606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgUVrRw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA2B1F00925
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074162;
	bh=yui2kVdCpkRdqE6onv8lwNNaERGQvAD7mJfqIHXeN3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BgUVrRw8xCOQPXPqj9BVBBMfe1a3R8YibN6pc4/lgeXdUV02QUSS22lDZqeP1ViFU
	 HFuCPlYVX3r8sJ3zQuWbL8HTd2wMiQvWphhKnSZft5+0ZaDJYIXjXglUsKeOUaie2C
	 ftF91mIsTinbdohIB8vEeY4P8oKTX2oBmAXMg+OhkHWdSuCr3qnaEygv5ZVbhfEyIW
	 z2X3OO1Zi/399HPYw7Nvva+AQwMjocRX15cVjXzIc3NyhiOjB857QmoMMubg+2rsFL
	 j1FiGCa268aEiikFDIAvwPu/dTL4wpRHo6e9E9fIjBioMDkQC+tK1SMOiIaiXB3r+I
	 etZzSSDBlys4g==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c14a204305so7368688e87.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+gzB/k2CiFuwSlOYbJlmupzc1nnHZNmktHaPWTXMNPz1kRbGoBArfSdQzDeNaXTSScUU2PZSEQhjM@vger.kernel.org
X-Gm-Message-State: APuU4Z/oNdj7LLz7MPimjiV3UO/WPpdQvhjvWpAivm9knPnf067jqMYe
	jfp+8KYNNdHIoYXbSp8ediVJWtuklmm6HE2TbPbBPufWgGRx6Baw5ZF/L0YAXqncTWXYnFKuQ1s
	6tRjxcscjMRCFnNJ9BOxoR8OkpS87LTY=
X-Received: by 2002:a05:6512:1048:b0:5bf:6c4c:62ce with SMTP id
 2adb3069b0e04-5c1bc81c49bmr9244405e87.55.1796074161105; Mon, 30 Nov 2026
 13:29:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119202909.7363-1-tiwai@suse.de> <CAD++jLn+QkdT6Gi5Uv_fHJfssrZAeM=wb+FytR5sSGLQbnjkuw@mail.gmail.com>
 <e8828439-9c3e-4612-a518-25b677405ee3@kernel.org>
In-Reply-To: <e8828439-9c3e-4612-a518-25b677405ee3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:29:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLnX+VvKOHkAeuXRBQH3+xQnvWUHe+KjBQYHnsLD_Pd9CQ@mail.gmail.com>
X-Gm-Features: Aa3M54p1yyJrZEAOAffNor7v6LniQ0u5ua-xO390MofEfx9NAtKkRT7ufZdfE8I
Message-ID: <CAD++jLnX+VvKOHkAeuXRBQH3+xQnvWUHe+KjBQYHnsLD_Pd9CQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: amd: Correct irq-enable readback poll timeout
To: Mario Limonciello <superm1@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, Linkai Gong <gonglinkai@kylinos.cn>, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:11=E2=80=AFPM Mario Limonciello <superm1@kernel.=
org> wrote:

> Thanks for looping me in.  Interestingly enough Sashiko flagged it too.
>
> https://sashiko.dev/#/patchset/20260825030428.1685182-1-gonglinkai%40kyli=
nos.cn

I added Closes: with that link to Takashi's patch.

Yours,
Linus Walleij
