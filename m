Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615431;
	b=eTrBATXJ3GbfHV5XQxLZvXB7TdHO3llhE2lI2zJVWj9tMZ1TQ1XCNH+n92LsFK/EzLj0
	 cpwyNnA5TyhoBJzsPCVWYmpKpN7r0lb5/Q3Y/+KuOgu2EeuSMvUft9hfxj2amZ7LdFtGm
	 Z55XfBLCwBAapJkatDrGHuIu4wADgMFpev4WUyRL++TwskbU+NYoua6xhVMlw93rKc732
	 ERc58K3uerBKh8kDCSY50s/oz8OUehDTI2WILU5eoIScbPFqku/LRLoOOz4DWl48FCa5S
	 8lm8wmrocebgaril0BcwjAuO6nsRoxm25jSdg8cHUWnDBWDHaX6u0mQ3PzLccsWthJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=L6euKrA61BEYdc58FMX18bC2fnMTu4DO+5kvGAPmUFI=;
	b=hhltLswc2Wuc9WdzXgTlyHwfD3IMP6FBzXjPgN3yX606XYx0rCuELnEcno7pAONUYKHN
	 mDKcZOpTDgi9Ce0Tc8HOPV6brnZlSfDFthT8xErBJvcwjweI/3xlJrsapriu1TcUro4hj
	 qYjgJzbHFqY8zMGGzdVvyg0hsLJXEX5c9EdtpLFXhjEBnw7i1Rv8f/PQDfHnVn3fl9uaU
	 Y3Y9y0B/G+iX1Gknwg2J1cjV2XOHj0mVss3D3snqMt/2kzYAzg4ANj2JRMBur4QmqtLN2
	 gSG0+pEgp8bcWrudo1GCvvm7WSCWsoxtXpz6DVqbDUejA3zKnvfN3PpxNTLbtz5qCbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg+Q+cIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6D0606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 03:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg+Q+cIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BF91F0093B;
	Mon,  7 Dec 2026 03:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615430;
	bh=L6euKrA61BEYdc58FMX18bC2fnMTu4DO+5kvGAPmUFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cg+Q+cIUE3Hy58I9MRjzJEayWziu977bnca9ZI24JLx6Tsea4RiQYtMg3Mn0dcRwc
	 K2aHQe4IVdbJHetxYkTiBo2oGcZD3IL+zZjkzBbaZasvr9r9ThboGa2m7hfx0yHHvL
	 YIr4kyegpVE/cePxB9HWEHS8VZknKiN7uqjWIufm/YLVM+q2Qk7knjsufPdhbPi7AO
	 NekMx5A8pS9Y6rNDga+RwYue8izIpmcsZL16j+qYEitlD3glhFVK1FgcenDh4r7oB+
	 eH4Hoqhg1SbHGM+BgQnM85b/9QerrHJhvmTrs4DLqNVlzehGr8SeB/ZpbE1+k7tjp5
	 qoQO019VciHqg==
Message-ID: <sashiko-outbox-253242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 2/4] revocable: Add KUnit test cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261207033612.161242-3-tzungbi@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <20261207033612.161242-3-tzungbi@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:50:30 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] revocable: stack-allocated revocable triggers
  DEBUG_OBJECTS_WORK WARN_ON
- [Low] revocable: KUnit tests omit non-revoked macro and dynamic
  lifetime paths
- [Low] revocable: duplicated concurrent access test body in
  revocable-test.c
--

commit 82bd05f76e776d72f5d8d374cdc14d269276d466
Author: Tzung-Bi Shih <tzungbi@kernel.org>

revocable: Add KUnit test cases

This commit adds a KUnit test suite for the revocable API covering basic
access, revocation, try-access helper macros, and concurrent access for
both embedded and dynamically allocated revocable objects.

> diff --git a/drivers/base/test/revocable-test.c b/drivers/base/test/revoc=
able-test.c
> new file mode 100644
> index 0000000000000..6ec514ff4c2d1
> --- /dev/null
> +++ b/drivers/base/test/revocable-test.c
> @@ -0,0 +1,607 @@

[ ... ]

> +static void revocable_embedded_test_basic_stack(struct kunit *test)
> +{
> +	struct revocable rev;
> +
> +	_revocable_embedded_test_basic(test, &rev);
> +}

[Severity: Medium]
Can allocating struct revocable on the kernel stack trigger a
CONFIG_DEBUG_OBJECTS_WORK warning under CONFIG_TINY_SRCU?

Under CONFIG_TINY_SRCU (the default for standard UML KUnit builds),
revocable_init() -> init_srcu_struct() -> init_srcu_struct_fields()
initializes the embedded srcu_work with INIT_WORK() instead of
INIT_WORK_ONSTACK(), firing WARN_ON(1) in debug_object_is_on_stack().

cleanup_srcu_struct() also never calls destroy_work_on_stack(), leaving a
stale debugobjects entry pointing into the popped stack frame.

The same issue applies to revocable_embedded_test_revocation_stack(),
revocable_embedded_test_try_access_macro(), and
revocable_embedded_test_concurrent_access().  Allocating embedded
instances with kunit_kzalloc() avoids this.

[ ... ]

> +static void revocable_embedded_test_try_access_macro(struct kunit *test)
> +{
> +	struct revocable rev_on_stack, *rev =3D &rev_on_stack;
> +	void *real_res =3D (void *)0x12345678, *res;
> +	int ret;
> +	bool accessed;
> +
> +	ret =3D revocable_init(rev, real_res);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	KUNIT_EXPECT_FALSE(test, rev->dynamic);
> +
> +	{
> +		revocable_try_access_with(rev, res);
> +		KUNIT_EXPECT_PTR_EQ(test, res, real_res);
> +	}
> +
> +	accessed =3D false;
> +	revocable_try_access_with_scoped(rev, res) {
> +		KUNIT_EXPECT_PTR_EQ(test, res, real_res);
> +		accessed =3D true;
> +	}
> +	KUNIT_EXPECT_TRUE(test, accessed);
> +
> +	revocable_revoke(rev);

[Severity: Low]
Should the seven revocable_try_access_or_*() macros also be tested before
revocable_revoke()?

Both revocable_embedded_test_try_access_macro() and
revocable_dynamic_test_try_access_macro() only exercise those macros after
revocation, leaving their non-revoked paths (returning real_res, entering
the scoped block, and dropping the temporary refcount) uncovered.

Separately, revocable_get() is never called in this suite, and every
dynamic test destroys consumer handles before the provider calls
revocable_put(rev), leaving the consumer-outlives-provider teardown order
untested.

[ ... ]

> +static void revocable_dynamic_test_concurrent_access(struct kunit *test)
> +{
> +	struct revocable *rev;
> +	void *real_res =3D (void *)0x12345678, *res;
> +	struct test_concurrent_access_context *ctx;
> +	int ret, i;
> +
> +	rev =3D revocable_alloc(real_res);
> +	KUNIT_ASSERT_NOT_NULL(test, rev);
> +	KUNIT_EXPECT_EQ(test, get_refcount(rev), 1);
> +	KUNIT_EXPECT_TRUE(test, rev->dynamic);
> +
> +	ctx =3D revocable_test_concurrent_access_prepare(test, rev, true);
> +
> +	ctx[1].expected_res =3D real_res;
> +	/* consumer1 enters read-side critical section. */
> +	complete(&ctx[1].enter);
> +	wait_for_completion(&ctx[1].entered);
> +
> +	/* provider0 revokes the resource. */
> +	complete(&ctx[0].enter);
> +	ret =3D read_poll_timeout(rcu_access_pointer, res, !res, 1000, 100000,
> +				false, rev->res);

[Severity: Low]
This isn't a bug, but revocable_dynamic_test_concurrent_access() and
revocable_embedded_test_concurrent_access() duplicate the same handshake,
polling, error unwinding, and teardown sequence, differing only by two
get_refcount() checks and revocable_put() versus revocable_destroy().

Since revocable_test_concurrent_access_prepare() already takes a dynamic
flag, extracting a shared _revocable_test_concurrent_access() helper would
avoid the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207033612.1612=
42-1-tzungbi@kernel.org?part=3D2
