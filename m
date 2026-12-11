Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998576;
	b=JSRE+H9AiEsYeqD0Am95gIoeeUYeHUHoE0qzEppzA0bDaAAjQEUAo9FxHtpSAiVYd7+Z
	 UVgi6H1kGZdPUPPMHmtvfz9j3Ug4AgQz3cBarUqcr2OKkj3oVx+aTGoePT65Bhj5s5w7L
	 BAp+E3YdW7C1P35jc/zZVcKJvB6IOxrmm5LYmWLmE2Vsz0EKVXR9SIMjBkGTPX0oyVrZn
	 8WowSkbTKXEeeSkflq7NBTDgWUlV8jDqvxgAhICgOIJsvB8Wfj/yZEsm7cdVRhCQt/DWN
	 vAhe0eNe8qEYDKRrre/duyS44GS6CIkULP//o408DuurANnSx/HTPe5qjPGSs8uYx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998576;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7DwoC0siKTepgQygpVZQhfyde7E92vugIrI9NrOM5IA=;
	b=BcxMddvMFsxA3UpwRzHLiZUynuG1dmZ9SOKQMoE6r1Cg4ISUoQ8F52YXEJIBbYB5f1zy
	 ckxledZoubSSNCIIVdx/q2g6w+RbhRNiG9FFF6P/yS1LwL6naCsBtyl14qCLiBUXwXtas
	 jNz4s6w1YWn/VMBbUkq5WX/HCcQA7wlbpTgxj5M9hRgSMRHH7/sEYf+MOdf58NkrhE5Oj
	 gUSCm/vB1D8qmoAzs/tdI2ecFAgo5MN9fKpXh1xUmawsJysG/G2MBNmQKReTDrfSgyzwZ
	 3I5rCQ6xing8gHkFLwPHBEc0xNahQ/zC7/W0NooXS2iKqfDHkca7XJI85KOhL2mir9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljoAXXY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D60606A331
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljoAXXY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F36F1F00A14
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998576;
	bh=7DwoC0siKTepgQygpVZQhfyde7E92vugIrI9NrOM5IA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ljoAXXY8Rxa342kkOe2aIFozRf53EAWtNf2g5CzfIFdUI+6TpmX7gGk2i7LT9vvrM
	 eFXIz0Yh4EUR/hzOSBLqnFDSQUarQNkZjZbq6y9KMbeGtZ6lk10k91+S0P7M6wIvBU
	 iAxjsLVAbfYBnJRtKEaBjvDhdrrVUt2Dh+bEdSs1EM4F9ab9wYbIoxXApgs6CQDZ0J
	 Og4IuWrhsaxiFNcWPoRwlj0R2k/KAR+7hXV9SgKSo8ag2xkqjiBXkh093CYC2Bfzv0
	 6VZgt4351Cl3ZEhXsTJRZAWR8lBdGO2spCP4X4W/905Z2O1t8Bypcvljv29B9wPLA/
	 Qi65DZdOOXwnQ==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1124515e87.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:16:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEj+xTEGpiPLJeBGbpg33aB472fIe2wnvPTeYF4ahql4mn1aRDugD5mqE728nh/6gHUC+hNllqtqgI7@vger.kernel.org
X-Gm-Message-State: AB4q+uHI8zGAg8uGK6udAf9sbuHvFu35ftcv6jPiNeYuQwAMGSmnFyXM
	u161pUB/jVb1v7WGMSolDQmWXCGAN3OWRbxYitAGIgV1JZZ2K30Ni5Hbgsd9OHLIdNAHeqPncdJ
	wXxO0G5V4xmtpm4cPlF2I7ZDgdgbB8u0=
X-Received: by 2002:a05:6512:acc:b0:5bc:cc46:1849 with SMTP id
 2adb3069b0e04-5c505592322mr757358e87.54.1796998575285; Fri, 11 Dec 2026
 06:16:15 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <663677670b3423e5d0d99c2607bbd429a1aa3af7.1796928987.git.hns@goldelico.com>
In-Reply-To: <663677670b3423e5d0d99c2607bbd429a1aa3af7.1796928987.git.hns@goldelico.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:16:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNhb9E5e+qC4WAvbEtHgNkPUsFVBOSQ2O+aj7A_ezzgQ@mail.gmail.com>
X-Gm-Features: Aa3M54raiVvB3doCzPocjs3RlGr31iDdQKTYTAj8DKSqSCi4vWBS79Srwe97TfQ
Message-ID: <CAD++jLkNhb9E5e+qC4WAvbEtHgNkPUsFVBOSQ2O+aj7A_ezzgQ@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, letux-kernel@openphoenux.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:56=E2=80=AFPM H. Nikolaus Schaller <hns@goldelico=
.com> wrote:

> PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
> Correct the pin assignment according to the X2000 programming manual.
>
> Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
> Cc: stable@vger.kernel.org
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Already applied but thanks anyway!

Yours,
Linus Walleij
