Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762510;
	b=qb0ACtdJpa8MBVTBk4rSPgV5m2U/WYIwqRN9cXcNk0iZkhuG2c9fX1LNGpnzfDDsYsJC
	 5dlsecgvtSfAty++artUKPcuB9D/SBeLBknO0z71QgYNcvrEsssBVTYwTtSJRvu0u7NG2
	 pG41BmT10ZB9Izt6lqm2HlPX5mBGWG7bsagHT19AKzmzwk6TB3JJeu34aVloR0IDyKGX3
	 YsnOoWA+d95ZPV6Lv65QKAZ0EP7+jzl/HvFIywmsfCUmI8gtXts256sKt1AJ1qHxeIq9x
	 tIZsxtYaV7LYeBEDz/XpEpR/3HNlls3IGU8wi/+/btPv29UKAOBQWyqVSxkmUBuiCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bFvhJ9PVvGcTWtKDZUdUSuR0xO14D1mKNBpTBtiuCRU=;
	b=J0eQYSG8TPL9Dho4Ac3toN4LfVhBpoTPRe7VPSH/8qmm3s/TK08aNNdllj0+AGeEU6SX
	 38p1gi0wKti+J2rU73eGaqr31pID/T6feYe1Xfa39UD9W+3Uvgrmz9txTauwEZFsErfbr
	 a89hljSaCzHm783urtRXZjRM9imCbBUCyuRPomVJopo+leSDysB9e/eiabquqaDc0upnw
	 io32miOofjY2JAxhonZFycba4C0LWYiu/xIl+Q9ipw+/JTHUCHD2i0Fut18AGzJuTaRh7
	 Y5iKxrnbJ1Um4ZYPUa3vDmj+PAT9dFgwVAFqVZWaxoEbVAHpb+mJMaAIA9+F2SCqEog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNkjqQCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B0D606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNkjqQCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146D41F000D9;
	Sun, 20 Dec 2026 10:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762510;
	bh=bFvhJ9PVvGcTWtKDZUdUSuR0xO14D1mKNBpTBtiuCRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNkjqQCHdvOXxKCx8SuvbzEtE7VdvD4H0kgh+9pibNFG4CRz4kcwitXhnJFVHTjHw
	 g5hmp1yJazKk9eGvYfviZuQwvPbe22y4wvbXmDx3R6qwc8qFlTtxu8EueghBAGdeaN
	 ECCiYHf5Ihr9BW32ejkCI9IxzaKPg7VO8OeL1xor3HmYgKwCf9e5VtlciOdunDurG5
	 GFUiFzhzJpUGvz1Oj4Vf7Xx4kVRHKvALm8eZ/OaEADrt/rJRSijFoh7NGiiTe9vZen
	 8bPU4Xt/f4ZITRXPE4uhHorHjGS0pdIKFPUbViRRw/mHMmDryetwzeD9y8pAcoh5OS
	 sVeJXPzBL3L0g==
Message-ID: <sashiko-outbox-280250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] software node: return stored argument count when
 nargs is 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220101410.70485-2-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <20261220101410.70485-2-cyan2254650260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 10:28:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] swnode: overloading nargs =3D=3D 0 breaks
  fwnode_property_get_reference_args()
- [Medium] swnode: kunit: newly added call in pe_test_reference() leaks
  fwnode ref
--

commit b6404127062f2af97148e2fcf85df55301ab1fd6
Author: Pufan Jin <cyan2254650260@gmail.com>

software node: return stored argument count when nargs is 0

This commit changes software_node_get_reference_args() to fall back to
ref->nargs when nargs_prop is NULL and nargs is 0, and adds a KUnit test
case in pe_test_reference().

> diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
> index cf495e67f0763..99281e2d34bd4 100644
> --- a/drivers/base/swnode.c
> +++ b/drivers/base/swnode.c
> @@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_=
handle *fwnode,
>  			return error;
> =20
>  		nargs =3D nargs_prop_val;
> +	} else if (!nargs) {
> +		nargs =3D ref->nargs;
>  	}
> =20
>  	if (nargs > NR_FWNODE_REFERENCE_ARGS)

[Severity: Medium]
Does overloading nargs =3D=3D 0 break the fwnode_property_get_reference_arg=
s()
contract?

The kernel-doc in drivers/base/property.c defines nargs as the known
argument count when nargs_prop is NULL, and both
of_fwnode_get_reference_args() and acpi_get_ref_args() return zero
arguments for (NULL, 0).

Because fwnode_property_get_reference_args() falls back to
fwnode->secondary, callers such as FwNode::property_get_reference_args()
with NArgs::N(0) now get backend-dependent args->nargs values and cannot
request zero arguments from a software node reference with stored args.

A dedicated swnode helper or an explicit provider property via nargs_prop
would avoid changing nargs =3D=3D 0 semantics for only one backend.

> diff --git a/drivers/base/test/property-entry-test.c b/drivers/base/test/=
property-entry-test.c
> index 89cdfc2f8498d..fcf01a4fb3f89 100644
> --- a/drivers/base/test/property-entry-test.c
> +++ b/drivers/base/test/property-entry-test.c
> @@ -451,6 +451,15 @@ static void pe_test_reference(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, ref.nargs, 1U);
>  	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
> =20
> +	/* passing nargs =3D 0 returns the stored argument count */
> +	error =3D fwnode_property_get_reference_args(node, "ref-2", NULL,
> +						   0, 0, &ref);
> +	KUNIT_ASSERT_EQ(test, error, 0);
> +	KUNIT_EXPECT_PTR_EQ(test, to_software_node(ref.fwnode), &node2);
> +	KUNIT_EXPECT_EQ(test, ref.nargs, 2U);
> +	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
> +	KUNIT_EXPECT_EQ(test, ref.args[1], 2LLU);
> +
>  	/* asking for more args, padded with zero data */
>  	error =3D fwnode_property_get_reference_args(node, "ref-2", NULL,
>  						   3, 0, &ref);

[Severity: Medium]
Can this new call leak a reference on node2's fwnode_handle?

software_node_get_reference_args() takes a kobject reference via
fwnode_handle_get(refnode), and ref is overwritten by the next call
without calling fwnode_handle_put(ref.fwnode).

Because node2's kref never drops to zero,
software_node_unregister_node_group() leaves its struct swnode on
swnode_kset->list.  Re-running the test then fails with -EEXIST, and
unloading the module leaves a dangling swnode->node pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220101410.7048=
5-1-cyan2254650260@gmail.com?part=3D1
