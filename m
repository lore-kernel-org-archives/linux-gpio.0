Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943386;
	b=MY/Zt27v7BS95TIqEbUJXg3ZwaFcgrq1e6eaAphR0fXoUR2JH1qbXOWU9kCyL0Bj5U9g
	 IVrsF8V34uO3UuEBSS8R1wZPzBr+x1eBBFxuHvUXJjfEGL1CNbgbZvWBV9I8onLfIsVzc
	 AuT0bSloEoMpAa/a1XlLaNUI47gB87NMjKxjpHSIBXKZ7VTkd2KP93/Vpw9rb2WZmf6uH
	 RtN8suCHlqm41hy64bBIVCyrzGOD6cBSGL10l5dCIlipmg8XeTYU9egGwZPZ9YbXWY3bN
	 VJyH1wCTKGwAYsHF/qjB1yGrj+X90+A6pTmNOp9MNc2QEbr3yu8PdKbJCfuvVNLlw3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SIO0i8TA8kk8ge7wGYGVzvWsy8BSSTlTkb0qLANv3rQ=;
	b=a1Hk364Vwzy0t9p2/Z1BrWu7Ne5f0vFM4h7x58l7sA2259WDWP5cRw9PgdncHLg98Fdh
	 d4vNrLy6dwrvyLX7Iw3+CqUceH2YJ4vW7M/WLdGbeHyruk9+0n7x+zo2TkaUw8lUyjLZ+
	 i13CaUG4GcZXiyUGTZSUPW1QqTxQMCuh6BUvGTfQe14/DsMgAqhHp4YYVSxoZMu935tlv
	 OLjLYzE9QzQtmULgAor1xrPY9eipf8S1I+v2RQhJdNE6fjNn/bkL6KDFWFCJJvdcvi2Mn
	 8kwFI+cO4Rsh2AzDEnldZaXr5sT+5bTNnq7tWA80tRiS+bPaULpqXY2gNVvC0aONBWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnI2scxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02490606A31A;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnI2scxr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797943385;
	b=DjYGeOKEnDNhEtLdpP8NWz+4j+PhpnVAlftjk07AOLH3cKNAzmJ7yKAGRA8Ad+i+Mnoe
	 +9yOezODCVdYjriXIz7mFG5+NlCSAFIZhiOWU+p3SjVKSBvPKaRork7wWCzK6fKaWu06u
	 22wcLqBy22nhHenZdz1Yx63btcRD7NxcdJ1wn1SOTA+0QNcM30fdWhTUHCR8YufKqpLbe
	 wEmNt0kYijV8CvbPKstqL5DFt1lwmrwG5bKfY4hfLckNmjy9gcJSL5gyIm8BTSpEFbClB
	 VKACX4jcDPtSUhdo7YB49sIFqcV9OAm08OPDtFCQTuqPkTwVIRud/NdlnOSwz2dQ3Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943385;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SIO0i8TA8kk8ge7wGYGVzvWsy8BSSTlTkb0qLANv3rQ=;
	b=EAGGeVpQ8q5vJDSJAzvI5EAKRz8e/y8Z7DiZtuQvkVRMWY7meCBLHlmBzlL4bFbgP4sM
	 ghGY5kwM/xvHcx8O9HgslHnEivJ3BBE/xZftITlnXegiIWK4x7dulnRy88dDdWKEM6rLA
	 z1mVHzslHjqdCVfH4NEhqLVAJvTSyVFGhcQAY7GoDr/RTFoVy2cTHqCY5HmgclDKI5fK4
	 sit689ZD0HlECdAtI80dPKbvXT/xvajh+a42N0fjb5LgahSMAjhjo9L7B//Ps8LL57I4t
	 VrHdLxHH071jSOnMQ4HdY1LkeJVekfmUd+nHd6fKP19dtM9oY8ICBpHv1mAehH3fWWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 553421F000D9;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943385;
	bh=SIO0i8TA8kk8ge7wGYGVzvWsy8BSSTlTkb0qLANv3rQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=CnI2scxrSrf5dlX433IEzHPU8WA4LqcqLc7kLZpuw18XViwkJh8KJEjNCtFTdS7+K
	 K1qfAV5Q0d5LsnnxTwaJh/7dHoT2+ua8MPpVKcQ+YP4carMrSxMWC5k7HB7DJq3EWL
	 nVz7W4wlFbQGGM4BcENM0Y3LN0lBkJeWnSt04/ad0bRbYu02sdTwcuDRq2UQytyF1F
	 hJ9gnJdDvqDsnJoY51Uu8VZUX5jyecBvfSR64ly4rO6WCtDcUKSs/wFiQ+9KtUSpM8
	 oNaFVTsAJfLdk3fvETG7lfMv2JAd8ss3Lg78rfiPHG9sJ27VL7PC/TK98cLHBhiHDl
	 8C93sOGgu4xfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A778D567A7;
	Tue, 22 Dec 2026 12:43:04 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] gpio: fix configfs dependency locking races in virtual
 GPIO drivers
Date: Tue, 22 Dec 2026 20:43:03 +0800
Message-ID: <20261222124303.496-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797943383; l=2070;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=LKcmt9JjwbabZfMQ7lw+DGwvOsPM/6eN2rSpzF7hgG0=;
 b=gMWkuFFrdi1+9st4O+nYs0KumFtGYEkGVgCJnPDn9w/3ihNGbIJ7tInKWlqCXYwGmW140gnUo
 SscrXeZaIxAAn4m4LL/5cXM/It18vr3ly1+Qq3xFQFzbAGZ+py9jt+C
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

The three configfs-based virtual GPIO drivers (gpio-sim, gpio-virtuser,
and gpio-aggregator) share the same *_lockup_configfs() pattern in their
live attribute store handlers, calling configfs_depend_item_unlocked()
and configfs_undepend_item_unlocked() outside dev->lock / aggr->lock.

This causes KASAN slab-use-after-free, list-poison GPF, and
BUG_ON(sd->s_dependent_count < 1) crashes in configfs_undepend_item()
under concurrent live_store() vs mkdir/rmdir operations (and in gpio-sim
even single-threaded by creating a hog directory while live=1, because
gpio_sim_line_config_make_hog_item() does not reject live devices).

This series fixes all three drivers consistently by:
- Serializing configfs dependency locking under subsys->su_mutex ->
  dev->lock (aggr->lock), releasing su_mutex before device activation
  while keeping the device mutex held across activation and rollback.
- Checking item->ci_group and configfs_depend_item_unlocked() return
  values and tracking depended items explicitly so partial failures and
  deactivation always undepend the exact set of depended items.
- Locking empty leaf groups (banks in gpio-sim, lookups in
  gpio-virtuser) and rejecting hog creation while live in gpio-sim.

Verified on x86_64 KVM with KASAN and PROVE_LOCKING (lockdep) enabled:
all single-threaded and multi-threaded crash reproducers fail cleanly
with zero KASAN/lockdep/WARN/BUG splats, and full functional + teardown
regression tests pass across all three drivers (including gpio-aggregator
legacy sysfs new_device/delete_device).

Bin Luo (3):
  gpio: sim: serialize configfs dependency locking and reject hog while
    live
  gpio: virtuser: serialize configfs dependency locking
  gpio: aggregator: serialize configfs dependency locking

 drivers/gpio/gpio-aggregator.c |  94 ++++++++++++++++++------
 drivers/gpio/gpio-sim.c        | 126 ++++++++++++++++++++++++++-------
 drivers/gpio/gpio-virtuser.c   | 115 ++++++++++++++++++++++++------
 3 files changed, 264 insertions(+), 71 deletions(-)

-- 
2.43.0



