Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650984;
	b=GzWYRYprhxF78pz4USgtPAc69UQXQLickW4x6hrCEPUHhoyaosi6yHAhgRnhQKKbR8OW
	 Wfqh+0RI99x0v5l2LUo6V66NjR+GGZ2jMLjLh6zXxFEfpjx4Z49uKfrSsc2W0L/3VlrEz
	 Y0Z3umOCijys1mItuZLpsCmid5ziQrU/QcWK7oodbE05dkeBZ49cZvirOr+7v35DHcBqj
	 Op9dB+hxtbAMLYjit7LZtyX6CmJGmfT4xlCmlhOsP+ROAjsVmoX8WVhzLNJ+lzGsBVU4f
	 sSGYTQMmA8u70pRa09swa2uRO9rOiM83C8qII4X4nt05ngMmRAGq0i6VeLtRkiog4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5utv+WCBa0mPgSe6tp2SIH+ZufyVGD+R7wmE0HvTfCU=;
	b=FC2IGNpj6DHGHuQmgoMc+ZxgcXy8Mf3K/zb4gBlYaQP0IS5+Gp2zUgGVAeTEcQIqp/Yn
	 TRjNl+/owi62wrC4/dAc6d7i5YpU4RTe/kf5SilmMNHMF514gEEhOq2ev8GHd3C2lO9vz
	 DIhzpKI8pl2CNFgN5KkWPw6K+X41hPzmX0lbtbG+v8OYrPpzqWVXb6ZuIMF/iC/LLIxKv
	 EJfu8bh1yYBIoklrF7FPGujcWUixpiXO0egO+x+HRULIAyV54xwHsnKt2Wp44ldHhGSEZ
	 RVe7tDSm0nmu/sHZxsbqjGi7sYeeatKzGMf1wdTcHY9LGPnCsNX99L/e61bIGhyQfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7N3nMiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 199E8606A681
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 13:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7N3nMiZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D4A791F00A13;
	Mon,  7 Dec 2026 13:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650983;
	bh=5utv+WCBa0mPgSe6tp2SIH+ZufyVGD+R7wmE0HvTfCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F7N3nMiZ5fdR5Dv2zlyatEb7fyRYFAhFjVrdIUrV7WN7waW8q7UxMd8mCo9PfK3sR
	 ppdfkTSOjbFadNkR0g6wVW77qzfNUBV1hLDQd8LBUWkfigorJY7lfHcWbBekznbhBi
	 V0vN/jHAiiuMawZYzSpHhBdm9+23D6N3Rhn0seKHsb1wKYqsqSiHBHnfbFzCBOi4KX
	 culAcw6su8ozMw2upwNJKdQh7FSDNwY7I1xXfRwD9Z655Mt6qAsPAYYOeRaEDbw+QF
	 19jmQag3bgnlut9h0C6ST4xsvAi6AGt3tC1j1/YmTtxDArRtDgfU0vcwYfkj/6YUTi
	 D0NblnbPmNjPw==
Date: Mon, 7 Dec 2026 14:43:00 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Payton Fack <facksweng@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, Vincent Fazio <vfazio@gmail.com>
Subject: Re: [PATCH libgpiod v3 1/2] meson: fail if systemd is enabled but
 D-Bus is not available
Message-ID: <ijbza3vdzaf7hw3wz2hpdso3kscelqblxjs64fwjqdvvwi2khv@ihgdj3nz7dml>
References: <20261202-master-v3-0-08bbf2ce59b0@gmail.com>
 <20261202-master-v3-1-08bbf2ce59b0@gmail.com>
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
In-Reply-To: <20261202-master-v3-1-08bbf2ce59b0@gmail.com>

On Wed, Dec 02, 2026 at 03:06:29PM -0600, Payton Fack wrote:
> The systemd data files are installed from the dbus subdirectory, which
> is only processed when the D-Bus dependencies were found. The check
> that -Dsystemd=enabled requires D-Bus only verified that the dbus
> option was not disabled, so with -Ddbus=auto and missing dependencies
> the build silently skipped the systemd files.
> 
> Assert on dbus_enabled instead, now that it is computed before the
> check.
> 
> Signed-off-by: Payton Fack <facksweng@gmail.com>
> ---

Thanks, this looks correct but can you also cover -Dsystemd=auto and D-Bus
not found? I think systemd_enabled can still come out true but we'll
silently skip the dbus/ subdir.

Thanks,
Bartosz
