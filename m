Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329946;
	b=LX03JmsqmeoyBX6S2IQ+wBt5p/rPAIkD//qoceoL8a5KlAIyXDS8G9tfaMGnBZknDjo4
	 LcoMNd1kjzjiMoyefguqytTB/NA5Kky3qVNpG4RkUUtiLSy966WbzfiL/TQNDGbJZBA0/
	 a4bzKNwKJC1K4djSqcVZMfmQVsN0Iqmv+xHf7ko4OfPkYggMNzQZ+wN4+RmJSGVkXArTO
	 EtVAXCMvC8FEvrCD+iXe+u/qNCDKkp1c3qK3l3PsCp4pmUnkMJK12DBPqDZoQ2nM+CKXM
	 IrOQx+RwUB3abrf9BAimn3Qdc88e3lvwu3a2tOtXly/t38OyTu3Z4K7IR4iXieQJnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329946;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cWm0/a9H++VVTcYvG9y1T8s3+VlkowRSDzkcPeDzwtQ=;
	b=ztP02MQMcppA4EC+/7f94WGO7oRmmdC96ZgVMZ6jxrdKdDa/fsO08y/QW2Yfl0NDA4Su
	 wnIJx9EWOlUglUg8K6/LTf9q6BD85W5sGd6Mjojl4NijnmGPaJanQzSwv4oT/IaPoMQjU
	 Ne33qHRVXHyvBKfmDwZDT+s2Cws+wA7PVUWmpQpWSE/rhjKMLo7/E2tRUm8WCFXv00+Wr
	 /+acFFZyXJRvwURSzu/5cPyn4yuPkK9etLOaRfB+FpUXLnsdMCIgjY2hlz9nrH0xgXVxM
	 GLdNTJLiNJLBhJOpNCnumRXw4AKHQXIjS8xB5DUPzHbZtkBuFfrpI/5SAyJD9nDCkcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7grQOZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F8D606A321
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7grQOZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502C91F0156A
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329946;
	bh=cWm0/a9H++VVTcYvG9y1T8s3+VlkowRSDzkcPeDzwtQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=B7grQOZeUzQw6TLQq2Qb3A/0qiMqcJcMkVCge2m2P8ZK7ksEOI9OWNhgWt6pjrvBm
	 hddKko6UWGLMKi2ZzjCelBmdGtuR8K8Z3Y2of0T3wXgKhS9SkXvq1OYcKVe8/mDBZI
	 D6neEGDU++pqOV22mO/mY1pCP/qdLECFiCfDmX6mxff6DQ2rKKuzUXvGt1JexDAd5E
	 IC149h3z7QJt4yNv+YKU/x5Pm+WOkJQWTgKUdtFVVJ7H+gm02Et0V3Do06wAMRkNSR
	 Bkyuppc/eOO8smvaz3O2lqQV64pqIZKAZq7zyfVSOiZO2nb50Sce7c8k7K7zXj0R03
	 Ep8gmrlO4MSjQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so324590e87.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:19:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF092eh2kmXSDRO1g+uKJU9kUKBFM2hEHNu/ybYXbrSSOImMMiFspVHM+e7pln6JZISlbp3EIfqaERc@vger.kernel.org
X-Gm-Message-State: AB4q+uG+1X7SWlW4xl0PxD0HBx1ObO0l9nqZ3FcQ7hatl1fwgGLYx1HC
	MpBUSJ4dVHQ7+vYQPxW3LRO0riigLAOg7bmkmJ3vchqCz4Xv1TnoWjqbS/U4gUytoHOevvR/cN+
	Nt4uV2vO317AJoOJ7P7uqR8DsiK9poPo=
X-Received: by 2002:a05:6512:32c6:b0:5c3:9bc4:366f with SMTP id
 2adb3069b0e04-5c53e7d5be6mr666140e87.57.1797329945119; Tue, 15 Dec 2026
 02:19:05 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214151840.16672-1-jszhang@kernel.org>
In-Reply-To: <20261214151840.16672-1-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
X-Gm-Features: Aa3M54qHCjBkoCXtzHlBqJTspEKDF2HYFu2FqEWYUudnXZRdPFvMAB14rRGuA4A
Message-ID: <CAD++jLknPjSHuXF4k9kL3pewe1OGCT+DqzuY54j_a+-gR4+P-w@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] pinctrl: berlin: add Synaptics SL2610 support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
	David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

patch set looks good to me now, I will ignore the Sashiko
ramblings because they seem fringe. (You can address them in
new patch series if you want.)

On Mon, Dec 14, 2026 at 4:39=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:

> This series adds Synaptics SL2610 pinctrl support. It is a subset of
> the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

1. Are all device tree bindings for this hardware in place?

2. Can you show me an example of a device tree using this
pin control stuff?

Yours,
Linus Walleij
