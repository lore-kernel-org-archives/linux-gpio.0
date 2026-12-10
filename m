Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919113;
	b=JYKxzFnLyVlQ3wLDTEjKAClkZkW8bPDLLZNGS6B9SyRYDArLl5LC0G2wUKqg6LX3Fq+l
	 ZApHTbGq56P0fJA9VrlXzG/RPl0LECrp8+/qZTzZSgLa27N6Co1d19ezRBybf+NR5YRZc
	 iAanQMgw1B71t4IUwF8XtliZixQhoqRRjuXTaKh/XN6u/kt/3u8RxgO1aMXeqCdBGyvD+
	 BOJ3MvR6sVtFxGn1slVLJx4vFi1hyPVXvZy34i8F7IXLgL7tPp7NWkQqLPfwSrNeXP6Tj
	 IcI9YLWAa1zHa4yS7mnwdDFu+pXcLeJi1tfvQ0pRl3V0lSNdde83QAtCxMb54kmYdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tOp8g2EYz3jRRyUY3pv6AOF6P6bacP3JC63w/KYqwJ0=;
	b=RIBec1D4MvOc1eZc1Yuel/eQUk/4E8hit//FwPkIrJm3bSCvrywvUhZiOwpGfghqJoHy
	 aZNx1C/21zO2CoFiHPn1jHp6qiEcOUKT7SsgJRQoydvRlMOYl4eZsney6nwERnjieoMrN
	 LfbxugKXfFn2Y8GLpSYSldupUa1IlxHrghJUKVX44AvPBqyyZp9eL9iQiUaO4a2xvouIo
	 /ekVb42NlyiVmpmXQ6pdICUrRrM3I+/eoHc9J1aI9LJUDM1OhqFFLFoFA6aHghVa766Ut
	 ufr6WWonqzYEZ4nus8wHpoM0Qa/mT5HxoSiqnfjo5dDslW1/PheayDCBDICz5nRk4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T6/8NhdX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 99F98606A31A;
	Thu, 10 Dec 2026 16:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6/8NhdX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 134CA1F00936;
	Thu, 10 Dec 2026 16:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919112;
	bh=tOp8g2EYz3jRRyUY3pv6AOF6P6bacP3JC63w/KYqwJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T6/8NhdX0lkrrMdH6fDEzxELbUAZ8bfPP/O2vgDa8fsw3qQrZuPg/UllPp4H2Mx/0
	 UbGwvMNXUC6m2NqQG8uNofd0lbJ00vOv8tQ+jRUi37yGWYI1P3QlFI9i6mxtk1e2Ya
	 PkyX4AKhgYzVpTXtXfXBcEqtmLOz4yjiqEnYk2I1o/lPasdI/jldq75ujXc3rxX3Ih
	 wv9tCzQA8QYSx8fSTr7pxQV6G5BI+Iv97xToUWT1tK/a49NxIvZ2idBKQwNYmnxW3D
	 lt/R7+o+pOQYXWS6Urjd47ipeELY9j7jnK5EHAfRJ3aEuOUK5unbcOtHq/P1vzPxZR
	 ONyTWeHtoIEsw==
Date: Thu, 10 Dec 2026 17:11:48 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: sashiko-reviews@lists.linux.dev, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Message-ID: <ticgqgj6ns2xin5lhatiqfrwrsnkv45mk6eyf5bzq3d57xyalq@37wivubykxic>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-260693@kernel.org>
 <axp1s8z_nE5qLQMc@ashevche-desk.local>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axp1s8z_nE5qLQMc@ashevche-desk.local>

On Thu, Dec 10, 2026 at 11:49:39AM +0200, Andy Shevchenko wrote:
> On Thu, Dec 10, 2026 at 09:37:26AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] gpio: split __free(fwnode_handle) declaration in
> >   gpio_shared_of_traverse()
> > --
> 
> ...
> 
> > > -			struct device_node *np __free(device_node) = NULL;
> > > +			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
> > >  			char *con_id __free(kfree) = NULL;
> > >  			struct fwnode_handle *curr_fwnode;
> 
> 
> > >  			if (ret)
> > >  				continue;
> > >  
> > > -			np = args.np;
> > > -
> > > -			if (!of_property_present(np, "gpio-controller"))
> > > +			fwnode = of_fwnode_handle(args.np);
> > > +			if (!fwnode_is_gpiochip(fwnode))
> > >  				continue;
> > 
> > [Severity: Low]
> > Can fwnode be defined and initialized in a single statement after the
> > of_parse_phandle_with_args() error check?
> 
> I don't think so. The problem here is the scope. And TBH I have no idea
> how 'continue' affects the scope of the variables defined with __free().
> So, the implementation is at least safe for all these cases.
>

Scope is not a problem. If your continue goes out of scope - which it
does here - the __free() callback will be called. You can move the
definition down.

Bart
