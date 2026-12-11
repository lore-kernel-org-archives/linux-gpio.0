Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006247;
	b=uHdTKJ512FzUcAoVWAnauYVpe+U8uz5jdZF8JJbR6v6mGNrTJmWDx5dveobRuesHU29Z
	 UfaaOYi+RdYOrzOukt0k2TcV+5s9WVHYBohfRLYjCggKHDagWchUiQEzCZmkwDWsCfvTw
	 6ur3i7WcUCFJaHdVYzVUH+IlzkHoq/yLWELdJpwAp534zYd2vBbEBBrhq8oPkhnoL+1JO
	 hVlOuYfDQZkqBGgg+piD2/tShONkWUADf9Gt7Vev5vg+b5c6uQd9so/tlK+rnTqUTm/tW
	 YgDaV/3oY/lamWqbbUuT1IJsV1OOuU7RYWSxUTdOO9uB7qg/ROgOTWmWgUS8P4QjpAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:X-Amp-Original-Verdict:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GYztWXuqheRNiXuHDZNsC6EfcbT4zlg5g/cKsz0TRbo=;
	b=e33kOJ29uhvBPseTNuh6lmA/BkI1ELH7CM+OEoI6z08ilhs+PpKsWeAonIsQKV0n1/D3
	 +3mG+0SxHGaHhJynvMcMJ/loLQI1ZjGko4frXW58mPhWfO6w0slO1nG+6mqlKrp5c/fZp
	 1vj74FZQPsMdi7dtkYoBqAv7qDSzzuXdjpruCBq/eZ/DndWhnmBraxBPezfVOSacuuQTY
	 9qe2XBIIs1AXo3EFYWwKpqbP7iVepnUF4YfhWNK4HPy8ffBbgeGLrwPkdcujOi9KeGyCv
	 nPYB2KxEMNsPCN77o7gIzI37HRzpljj9m1LnXBFEwBoMQPTuOTotEHYAzXZYc1mkUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=2aOj9i+y;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63515606A31A;
	Fri, 11 Dec 2026 16:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63515606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=2aOj9i+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797006256; x=1828542256;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GYztWXuqheRNiXuHDZNsC6EfcbT4zlg5g/cKsz0TRbo=;
  b=2aOj9i+yP+fH4mv53KJZtvqtzI/LsoP/tp2D1CG7z/xeA5llB8FyEIWb
   dFp6uBDwWhFJNnu3Ss42O01G3wxpMvEi5frleuv6w58bo1vl+GRYiWOhx
   CyFoZVp8giSshlRfYyVdImcVJy5Rh6KJ9FVg7otPaX5qwnjzv45WwTuez
   jDboha54SAcX01RtXlgdBXIE8G/9nLWjczD7e39CzI65x1N5U6EBiAtGX
   XQzroqX+YBzDao99I0bD5pnN+207mTSLbbBv3KnS524mw1s0s5qKbEatY
   pWB8BKWlPR/oo0SDOYz7pkuLb/tYpmmmh9NZyr9s3rGneFhWtP3xDItqc
   w==;
X-CSE-ConnectionGUID: Y8tjWFbdSb++gzjewOOZgA==
X-CSE-MsgGUID: or2gCJhwSxaBInMfeMcgDw==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="78771398"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:24:15 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 09:24:06 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex03.mchp-main.com (10.10.85.151)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 09:24:04 -0700
Date: Fri, 11 Dec 2026 16:23:55 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Linus Walleij <linusw@kernel.org>
CC: Conor Dooley <conor@kernel.org>, <Jamie.Gibbons@microchip.com>, "Valentina
 Fernandez" <valentina.fernandezalanis@microchip.com>, Daire McNamara
	<daire.mcnamara@microchip.com>, <linux-riscv@lists.infradead.org>,
	<linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Message-ID: <20261211-showoff-whiny-eb1339f566f5@wendy>
References: <20261209165355.3775544-6-conor@kernel.org>
 <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="eOTg0YwxSKNl5yTP"
Content-Disposition: inline
In-Reply-To: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>

--eOTg0YwxSKNl5yTP
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:02:14AM +0100, Linus Walleij wrote:
> Hi Conor,
>=20
> On Wed, Dec 9, 2026 at 5:54=E2=80=AFPM Conor Dooley <conor@kernel.org> wr=
ote:
>=20
> > From: Conor Dooley <conor.dooley@microchip.com>
> >
> > Hey Linus,
> >
> > Some more things that were spotted while reviewing the u-boot port of
> > the driver. Only one of them I think has any potential for impact on
> > any actual user (the array size, although it'd require a non-compliant
> > dt), but I don't think any of these have a significant priority.
>=20
> Patches applied!

Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
clean them up or is it a follow-on job?

Cheers,
Conor.

--eOTg0YwxSKNl5yTP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwjmwAKCRB4tDGHoIJi
0uvsAP93ACCfq03Whw1Qit9RVPUXff9fZdh+8T4blxzK/kFmTgD/VB80fztEoFdr
KIcLFLSqUbFe4rZGTxA151GvndPHuw4=
=82BD
-----END PGP SIGNATURE-----

--eOTg0YwxSKNl5yTP--
