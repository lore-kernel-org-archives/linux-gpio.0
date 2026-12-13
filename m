Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198038;
	b=AdwAw61xRwSRVIRO3oz5doaSYiWgfdR90aBlYYfiKNXVzesTYhFQPZvHl8+FAbIpHC24
	 ghdpfnbMDNrNQd/rByCIqj1iQSeC5/2rXToEfdPbNEvLlv8v05LAvtwweKx7pcBnAK3Bx
	 br0z/TzmNqarygDsCQ4GHoE6bl2Mea8T5/uss9cFzvBclaFz7sYVeyOsu5r4XRvNx5hIV
	 SxdP0u+JQC2hk5SecAPe3aK1MmlA70mmgE9olbULEFt4Td1WpHTvSdFUM19dJ+yOY70QS
	 DdOapKP7gppMdFJWqYSG24gSb6ASgIiatQZE3lhnnY65gQ8045Mgv0BZewqyRKXN0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f5JLVlAIPxzXS3pElQWn24q3aS2lNTfLWchB2Gzgpuc=;
	b=IC51tPZNT2GTY3e4VNppXHpu20pbdFD5fqMy4Zh+uD1zhD8i0i+36cLpGKDOMN2aRdnn
	 1pejfuEJQcetWZ08vzsxyeLpoyr+0xl5T/3uNua8++EBswbbGnCAYl6DI7bRBpcPJ/0cN
	 2s+d+rgtU8iLJ0YCiEO6JRsv/hYSgdWPCySEjacGGYAPu22lKZ+HhJyttQgYxvdhc5z2D
	 mRkZvsLV3fVCS9Mh2hIe5lYyaooSnInTK8OWNYHBTOvZpBJBgB9Jav8gJlwEzt6gE8rpQ
	 gkhxN1zydrtDSCh7QCFWy9uYj78y02htq9ddIXpJIeYpnFaM+thio1TznVoAXigFL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y98v1vAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B830606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 21:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y98v1vAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535CA1F00936;
	Sun, 13 Dec 2026 21:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198038;
	bh=f5JLVlAIPxzXS3pElQWn24q3aS2lNTfLWchB2Gzgpuc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Y98v1vAL4v7CgZCM5oE4DyLTEOjV54o89u3dnQWgLpVRuCfauC1oZqqizJIlU02Xz
	 DxVWBc1oYeUoNiXJ/bfxSjSMv46rt3TOf+Ubh3HaLJP0Qn/5tUyGnz6GBqxyz8WXm/
	 8SwaCfyJkM1vorY17MpvAjJxTMXIK2WFI/CgFcGo2AxxvCC/UYT90j3H4FCO8eSq4H
	 F59/xuYAseU7q4n8xp1Pk0mwh6zNTlRFYYOgi2BHtquKe9w2b5/v120glTn1wcGtTM
	 6qdwTxcnG8w1tbet+RKoHayg1n8X9dEjiEEqCZTYuVoG3RjOq+ZNKX5JiUSTSwz027
	 an4x66LENrE/Q==
Message-ID: <sashiko-outbox-267305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] gpio: stp-xway: fix phy4 gpio mask offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksander Jan Bajkowski" <olek2@wp.pl>, linux-gpio@vger.kernel.org
In-Reply-To: <20261213213328.2001127-1-olek2@wp.pl>
References: <20261213213328.2001127-1-olek2@wp.pl>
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
Date: Sun, 13 Dec 2026 21:40:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: stp-xway: missing Fixes trailer for commit 329afb94e005
--

commit 02b462a2d4f7d6cae9b79718c6dca07c340d8219
Author: Aleksander Jan Bajkowski <olek2@wp.pl>

> gpio: stp-xway: fix phy4 gpio mask offset
>
> PHY4 reserves pins 17=E2=80=9319. I've tested this on a D-Link DWR-966, a=
nd Greg
> confirmed it on a Draytek Vigor 2862. The previous incorrect value came
> from GPL sources for the DWR-966.
>
> CC: Gregory Dymarek <gregd72002@gmail.com>
> Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>

[Severity: Low]
This looks like a bug fix for the phy4 mask offset in xway_stp_hw_init().
Should this include:

  Fixes: 329afb94e005 ("gpio: stp-xway: automatically drive GPHY leds on ar=
10 and grx390")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213213328.2001=
127-1-olek2@wp.pl?part=3D1
