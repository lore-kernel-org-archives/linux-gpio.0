Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615765;
	b=uWeDkHfhUHUGeb+1DzlSAjYHPIANjCKwaAiGwmOTGvZNcos9zPyp8x+5NKJvK+93UGAR
	 KV4kGrqPGC7fl+hHm2OSY2+84rnAd0WUO9cz+ygBmU4zVwiGrsL3qZ9o5a7h3SUisudvE
	 KRm0gbQBquJGpleTGOeeYZCeeARfcnjolWhk0u84NlOH0L0yDzM5Jfklzi59bB9913YsM
	 EKCerYcqZPLCjO+9Vfwnf3SETkgonCZU2/2f+TRCJjy1maGN6Ze3HevyjEGJqEgVAakxO
	 UMUy5S57/HUUwQJsqxA5CJsT03bUz7SVbH6Z5zWEZfS+0UWIVpRU7PMglRpdnS3SUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3+YR96PWkhavdaLhPL6I+T9SCmvXiaQ/3ZcgKy4nBAA=;
	b=HWuIoyUEc+eyHPDCZIaWpqwWL3ZUSVueZZ8d2rpyq9vViUyWaNAlJa0UKe82OcQrCgOS
	 SsIAYQrQgxd8DdlB4qr8XSktSLsdTb4rOmsOWnN5rzERmLWFYdWXkiFLn7JoWZLXwaZz1
	 TYpP24JWjM98jjVF5ZkPWZ3KNd9uF+tOFAo9OfvCno+l8yP4yMXuiYTTNC99hFzoXmAm7
	 SkhSR5o+sbZAclYO9MWxV4EKpGYwZwHztHZKpsA8pTdQmhFlSf/+QXKGyqMXd1pEY0Szw
	 lVkluvMbKoRxRbks2+lKJCivSnuquJxeM/xbNvQt57rWa5gFWZfehwBIr8KrrfwGSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EquPPRkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A462606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 03:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EquPPRkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA361F0093B;
	Mon,  7 Dec 2026 03:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615764;
	bh=3+YR96PWkhavdaLhPL6I+T9SCmvXiaQ/3ZcgKy4nBAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EquPPRkpIzkk/Sz1q9H/s5vLW8DVkCSyBZJUT7k1+YEP187C19Wsr0ZGwmrwHDDoS
	 QJcmi/ZIQ8TS4UTSsQepPV5JKZp6xmFoZrZ6xhfd2iTKzbF6AeiYra/M6OtYWamSt2
	 ha9SqfqgeQcyiAmev2YTv9GvZFZgPFQSPj7LbVLkr5NXnTHMCpg9oTKyoqUnLHZFXG
	 XKVcCDxhb0NWeT5qSt4ze3XKysa0SWZpsgbkQxITVy6W3R2ZL3PlyoQUmX0Lah+VRO
	 jv1jXY0qrj0orIECEwKK3+8WCRZ4DseSO7tDv+NXJhcOfE7ote46lAYGYJOpIN+9ge
	 Mg3w73e5RkYMg==
Message-ID: <sashiko-outbox-253248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 1/4] revocable: Revocable resource management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261207033612.161242-2-tzungbi@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <20261207033612.161242-2-tzungbi@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:56:03 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] revocable: shared global lockdep class key in
  revocable_init()
- [Low] revocable: missing sleepable context docs for provider lifecycle
  APIs
- [Low] revocable: undocumented single-active-access rule for struct
  revocable_handle
- [Low] revocable: undocumented withdraw rule on NULL in
  revocable_try_access()
--

commit 27d161c9ac13e3cde6d5fb07dfc824ee4d84632a
Author: Tzung-Bi Shih <tzungbi@kernel.org>

revocable: Revocable resource management

This commit introduces the revocable resource management primitive built on
SRCU so consumers can safely access resources that providers may
asynchronously revoke.

> diff --git a/drivers/base/revocable.c b/drivers/base/revocable.c
> new file mode 100644
> index 0000000000000..64ebd2e7411e5
> --- /dev/null
> +++ b/drivers/base/revocable.c
> @@ -0,0 +1,307 @@

[ ... ]

> +int revocable_init(struct revocable *rev, void *res)
> +{
> +	int ret;
> +
> +	ret =3D init_srcu_struct(&rev->srcu);
> +	if (ret)
> +		return ret;
> +
> +	rev->dynamic =3D false;
> +	RCU_INIT_POINTER(rev->res, res);
> +	return 0;
> +}

[Severity: Medium]
Does calling init_srcu_struct() inside the out-of-line revocable_init()
force every struct revocable in the kernel to share one lockdep class?

init_srcu_struct() declares a static struct lock_class_key at its macro
expansion site, and revocable_alloc() also delegates to revocable_init().
As a result, calling revocable_revoke() on one revocable while inside a
revocable_try_access() section on an unrelated revocable hits both a
lockdep recursive locking splat via srcu_lock_sync() and
RCU_LOCKDEP_WARN(lockdep_is_held(ssp)).  Similarly, holding a common lock
like device_lock() across revocable_revoke() in one subsystem and inside
revocable_try_access() in another produces a false-positive circular
locking warning and disables lockdep for the rest of the boot.

Making revocable_init() and revocable_alloc() caller-site macros that
declare a static struct lock_class_key and pass it to __init_srcu_struct()
helpers, like init_srcu_struct() or mutex_init(), would give each callsite
its own lockdep class.

[ ... ]

> +/**
> + * revocable_destroy() - Destroy struct revocable.
> + * @rev: The pointer of resource provider.
> + *
> + * This destroys a resource provider handle embedded within another stru=
ct.
> + */
> +void revocable_destroy(struct revocable *rev)
> +{
> +	cleanup_srcu_struct(&rev->srcu);
> +}
> +EXPORT_SYMBOL_GPL(revocable_destroy);

[Severity: Low]
Should the kernel-doc for the provider lifecycle APIs document their
sleepable context and synchronization requirements?

revocable_destroy() calls cleanup_srcu_struct(), which sleeps and requires
no active readers; revocable_release() explicitly defers it to a workqueue
for this reason, yet the embedded example in
Documentation/driver-api/driver-model/revocable.rst calls
revocable_destroy() directly from foo_device_release() without noting that
the final put_device() must not happen in atomic context.

Likewise, revocable_init() and revocable_alloc() may sleep on GFP_KERNEL
allocations, and revocable_revoke() calls synchronize_srcu(), so it sleeps
waiting for active readers and will deadlock if called from atomic context,
inside a revocable_try_access() section on the same revocable, or while
holding a lock acquired inside one.

[ ... ]

> +void *revocable_try_access(struct revocable_handle *rh)
> +	__acquires_shared(&rh->rev->srcu)
> +{
> +	struct revocable *rev =3D rh->rev;
> +
> +	rh->idx =3D srcu_read_lock(&rev->srcu);
> +	return srcu_dereference(rev->res, &rev->srcu);
> +}

[Severity: Low]
Should the kernel-doc for revocable_try_access() and DOC: Overview note
that direct callers must still call revocable_withdraw_access() even when
revocable_try_access() returns NULL?

Unlike most kernel try-APIs such as mutex_trylock() or debugfs_file_get(),
revocable_try_access() keeps the SRCU read lock held on a NULL return.  A
direct caller that returns early on NULL without withdrawing leaks the SRCU
read lock, hanging revocable_revoke() and causing cleanup_srcu_struct() to
warn and leak the SRCU allocations.

> diff --git a/include/linux/revocable.h b/include/linux/revocable.h
> new file mode 100644
> index 0000000000000..bd432955a9c51
> --- /dev/null
> +++ b/include/linux/revocable.h
> @@ -0,0 +1,222 @@

[ ... ]

> +struct revocable_handle {
> +	struct revocable *rev;
> +	int idx;
> +	bool dynamic;
> +};

[Severity: Low]
Should the documentation for struct revocable_handle and
revocable_try_access() state that a single handle supports only one active
access at a time?

DOC: Overview describes struct revocable_handle as a per-consumer handle,
which can lead a driver to share one handle across threads or re-enter it
from IRQ context.  Because revocable_try_access() unconditionally
overwrites rh->idx and revocable_withdraw_access() unlocks using that
field, concurrent or nested calls on the same handle corrupt SRCU unlock
accounting and can hang revocable_revoke().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207033612.1612=
42-1-tzungbi@kernel.org?part=3D1
