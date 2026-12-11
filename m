Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975562;
	b=BPZVbURwgDlaCu7tFx4y2BEHhm/PVfUtI1exYVWx/czhewY8L8Qul9+qbTV6zHg95uAt
	 21LfVUZepvabeu71tB6GOiAwDWw4iWsu+Q0g1pbma24eakI3esKFctzNqoTrMJAclNPB+
	 TFjqKZzbk/Ee7584gRFL6zpmpPuXcrIpt1bG9yX6dHv9qv1wFWDKM86GMXBrRImjhOY90
	 G5Hi4F0yavu9pCItCE1PLWaQxXduqyM2l6Y5ycKhA0Hf0ozSGoqQAkTUjpbgTCrW7AxLq
	 fMAvoX1qmYWcEFxxekGkqYCwV0pvQ1J8WRmxrLvcXtUZW5s3dCHLfsE5/0OqxzEpjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UoY01C+ZBOIAP/gLYiC/Xo8jjMRuPu4pp1lvgxqf9EE=;
	b=vmTxIUF/qNzR5JXCVP11ybyy2jXgd8z5Lq87v15L1v0o0Fnl0uNcxuUw2l/21NGWk/EB
	 wh0R0hvmxmKa4fP/uoMX4NbSjEhdl9izN/GUOt671TI0jjifvOcXUuKAkvszAb79qHqNz
	 8fBzUfyExxZ9O8Gpreng4B/fpdyRWykCcitgNuNacHpdvU4PR0o4NJaJwm7bo3geRyJbS
	 vv9S+0L3uzgnruVARk+HWFdJg9l3EpnlkCE8AUSu+KLt85wWuLY0cHKX9gE+mHQpdNGSE
	 +mg2OSBedeJGDDNHMZtjZUxLglV9LN+4HZ1KBlPlxCFFoBk4AdKFwYnR6FuoSe1rLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNItY7vj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E012C606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNItY7vj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7EEA11F00A04;
	Fri, 11 Dec 2026 07:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975561;
	bh=UoY01C+ZBOIAP/gLYiC/Xo8jjMRuPu4pp1lvgxqf9EE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hNItY7vjtTdRvU7Mdqh8SZ5yGXCibPOG/MAlseXnDIlItZngeAqwBmXnJpA3WEdKO
	 h281FBz6Vc2PYebTTGA19AVN2O8tv7wYhEjvqONo5KzvWkwaYWrk1al7wGKIHOdoaK
	 93URVHpYwXNp0T90F6osilVYP5H3gVWN5VlenfVKCRWtqmfJorbrfp1tPcVn9tnz3n
	 EaejZXd9Qn3lFsYRV0S0EHWdZyxvdMRc0VgYKusC6ou+5KDMzbv224ysdl/i4zkOSG
	 LvJ52Qt9wuE6+MCA8z5pGzb8FuXIIlYg9sr4Ww7R51W8ZeiCapEVFHAJftpCmkcMf2
	 uyxQqF0Sc2OhQ==
Date: Fri, 11 Dec 2026 08:52:34 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <3tgs3o4qxwyrxktd65iavvgxm7s6p2o34bzinqhpf3smb5ffsb@verlykoer4ue>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:41:54PM +0100, Linus Walleij wrote:
> On Wed, Dec 9, 2026 at 3:26 PM Bartosz Golaszewski <brgl@kernel.org> wrote:
> > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> 
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > >
> >
> > Does this series have any dependencies? Sashiko failed to apply it. It
> > looks good to me but I'd like the clanker to sign off anyway.
> >
> > BTW Linus: is it ok for me to take it through the GPIO tree?
> 
> Who dares wins!
> 
> I have other patches to these drivers so it may lead to conflicts.
> 
> What about, you try to merge it into linux-next for tomorrow and
> if that conflicts please merge the base patches for gpio on an
> immutable branch based off v7.4-rc1 and send me that branch
> after merging it to you for-next and I will apply the two
> pinctrl patches to my tree after pulling that?
>

FYI There's a v3 on the list:
  https://lore.kernel.org/all/20261210093024.842770-1-andriy.shevchenko@linux.intel.com/

Bart
