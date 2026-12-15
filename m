Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330075;
	b=pU5TupVTXrvYT6G5gyV3ggJSAwgvOXqHwLO8P1WfS/6X7NLL8pORA1aEDqTi6SZcrX3d
	 hMlPv+LeRJXkBwNARf76tPHIphRPGMPuHcAwL8KApVrBH459KVMV00za8ST4w2l536au1
	 K9o8B5kMStz/gChSizJHJbUenNPVyjx+NJnc96QqGv9gF9oCAfT7hwIGhBXAwquH1Q3UN
	 qkYWcx4otuqkYF0WaD74dHNhbb4UxMcKFUVe2EaNX3Uc6uoh1qgJ6dqLozlfznVQ4Lteq
	 8hP+IV/uXL1qH5+1EWk33ZrZQ9x52rXa1C/3jHfB1vG0zzdvz1+yoZqmEtCF2IsIuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330075;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rtwy2i4VDB8KzrwxE1ebpGTLarUrlI22h9ETnroCfBw=;
	b=P/JX2KZUsBRu7P8mLz0yHlCV7plFniaX4S3Qas9wPH0D3KXYbj3ug0LYNqrfLUakVcpg
	 T7dfXYjijeh8j7PMMNqE9/FFt+f1AJOcdvnv+tPu9lXtdafmOF57BxTZQiKQeZfdmd/zH
	 L/hGBdHlumvquZybUcCjW5CoeSj1xOoegXEzen3lCmgW4Zo4JmZNGFmyTiHJCHrOEUd90
	 DdHcQ9S8WFOcnP3YtpCFrjeHPJNyMTvOjXreSqdVoKCEUqWl3MA8YzDcUpQJuPIrkn4Sa
	 38nzzMB4oAzngCbenKrguKRsDxsAg1UG/aRqrXKPrYxueaklMSVAprz4JeKnO30Uj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odqY1UDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3F3606A321
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odqY1UDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6A91F01565
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330074;
	bh=Rtwy2i4VDB8KzrwxE1ebpGTLarUrlI22h9ETnroCfBw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=odqY1UDiDJtF8T0CkzpFI3PzDk5xK61T4QV6yLOlJmmaTiDEW+5DnvmXS/BnFN8QY
	 V5OapDZ8Q98Ym1C8GMZ8SRtFmeU5OltDtsC/uacZ9b7IJ0k/Nngp7SkHjC3G8+6G5P
	 6ROwxi6R96y9JvVd2C0qdDrZHV218BDM1b1IBHPkYQbIUi17KB4GjFmQvn6+Cfekmp
	 2nrqryeBI8mXSztg5+5/lec6nXmsczhEkNobkPh0LFVXU1pJyU9BgQvOZieYPMuLND
	 VTTLL2/1ey8cqXtJsOqy3GPBISlvr+Karx6o3hR9zeCqmh7EQw64epwkJoDLECjXt6
	 OkCog7mL/QPvw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso420454e87.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:21:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfhC0oYsDEkUT/MkY8q3WR6Sh0u0Mr4lGAb9piEhJ6ZAsraA0xV9wkN8YFCY/qoJ+bhB6fEPcF8WCw@vger.kernel.org
X-Gm-Message-State: AB4q+uEBWsw+T4qGTh7EiIWUaVfPPYTw20cIJBkU2cWb/4iV6315ijOo
	lUpYGYHRPUPNb4o7ehQSFqdJXgUqVJ8K29/Va6QNHzA3gP3/zCyVDpBoJCIpfNA9OOI4ZsN/DOJ
	d33XjhitXQTGc+vlQajXCoaxKI7b2ucQ=
X-Received: by 2002:a05:6512:10c4:b0:5c1:5a36:b041 with SMTP id
 2adb3069b0e04-5c53f50f0b7mr621456e87.52.1797330073379; Tue, 15 Dec 2026
 02:21:13 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org> <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
 <20261211-showoff-whiny-eb1339f566f5@wendy>
In-Reply-To: <20261211-showoff-whiny-eb1339f566f5@wendy>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:21:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
X-Gm-Features: Aa3M54oTH_LNzUmiaOz7V5ldwnv6hOtCEC5rpjFx-armNgDp8Z-KVNseW8iGIIo
Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor.dooley@microchip.com>
Cc: Conor Dooley <conor@kernel.org>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:24=E2=80=AFPM Conor Dooley <conor.dooley@microchi=
p.com> wrote:

> Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
> clean them up or is it a follow-on job?

Just do follow-ups if you think it's worth it.

My stance on Sashiko moanings is that when developers see them
perfect becomes the enemy of good, patch series are iterated forever
and just swell out to dozens of patches. It's better to merge first
and fix up later.

Yours,
Linus Walleij
