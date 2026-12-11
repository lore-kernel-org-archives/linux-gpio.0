Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005822;
	b=dnCpXz18snuXXGvhpxcecdYcrGCLy48sQlWELPcRk+RGRAm79+VWcYD7ys1LK9C9LX/V
	 mNyJflQhumJjorVVwcwph0IKwBs1ylZXZPcc5ZM9GemIjn+tNq2uil6vDYwiROQfk2E6f
	 WakZLsG0/LR9i/8/j3xH++WvUORYGqklytZ91tBf+zh3kJ8v+VqPdxPqQ0kCaLUJ7/tDo
	 PiWGh4xJLvZUTiPF+eKPGu7GjXZnbkO0zC7SBVpybN1WpA3Ge4cOR6qlf/IRehdvE9ph8
	 Kp9k0U48Zn5gwtFLEcc0Ucp4ugy9bvZUYOFWYKNDY7SLn/baVsVre1MSiEJiParTueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005822;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=XXQ9HxOA9+Pa2zxfJqv6F/lScncIpMl9U3Zv/Nz8EYw=;
	b=2d8RyT84NZcnQK0HDj5qvPzci8gbF5k0lv/WGvlInMEEc6P5ROYYf5KUOFi9um9yLFsk
	 AkgvN8vIMLfxDFpjcGOglyYidEQM8lhFvDmANk5BUMoJAQtsFWMOK3/bEtzY5Qol8M8FO
	 FbR1LLEVn7+10jpg2G5wAf+In6Hl3QAme8SuIVyCtBYRQI3N3QAaZ2u/yG6gnnKPUYEBK
	 mjcA0dLu2qorM54xTq0JbpXAgtdvjZYHj0puJLBbwn756TlIitehyzvmd5uqYwhI5QJ7/
	 KySsO8eNvPnEVhKdM7xk5hP4Ewb+MpstYvwtXgWG9XfCg8JjutYlkpYqZerj4+p+jQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=CfvXaU2K;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EE6606A31D;
	Fri, 11 Dec 2026 16:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=CfvXaU2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=XXQ9HxOA9+Pa2zxfJqv6F/lScncIpMl9U3Zv/Nz8EYw=; b=CfvXaU2KCpyk+VGABxdyfKjuez
	qbjzvqJr3jPH5iprmSKz+H2mcGGmJ2dnzGS1f45zuzDvFtAQWBjKIyeBsQq63ZFWxCKVSCNOKX3fp
	7l46S1EciCh7uEoOk2QlyVk2rCcMzb0kqNssTL+VrW2yT0Ct3fW74TIcrsuAxnNAvh3l42tuHtoZE
	o2jRaKRq34d5QYzZNWCToQsvuupEa3luNK3Kjwylrhpj0uE2WCwfxq1PRQ5O+lXmoKoKYbE6luTbj
	zlo4xleaNzM8znqnismu9GWvKDvUjxpR7RWbQwHSQQmKm5kpMxqb928cnqyt7ADVqbixVZDVqT5GR
	AOXZz7Gw==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ip-000Bo8-1A;
	Fri, 11 Dec 2026 17:16:59 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ip-000CEq-19;
	Fri, 11 Dec 2026 17:16:58 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Date: Fri, 11 Dec 2026 17:16:58 +0100
Message-ID: <4328872.aeNJFYEL58@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261209-groove-imperial-7ae1ca4f41f6@spud>
References:
 <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
 <7227808.LvFx2qVVIh@steina-w> <20261209-groove-imperial-7ae1ca4f41f6@spud>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Am Mittwoch, 9. Dezember 2026, 18:42:37 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Conor Dooley:
> On Wed, Dec 09, 2026 at 07:39:21AM +0100, Alexander Stein wrote:
> > Hi Conor,
> >=20
> > Am Dienstag, 8. Dezember 2026, 20:20:25 Mitteleurop=C3=A4ische Normalze=
it schrieb Conor Dooley:
> > > On Tue, Dec 08, 2026 at 10:21:54AM +0100, Alexander Stein wrote:
> > > > From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > > >=20
> > > > The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
> > > > PCAL9554B/C types.  Document the "nxp,pcal9538" compatible string.
> > >=20
> > > Why can this not use a fallback to an existing device? Ditto for the
> > > other comatible you're adding in this series.
> >=20
> > You mean something like this?
> > - items:
> >     - const: nxp,pcal9538
> >     - const: nxp,pcal6408
> > - items:
> >     - const: ti,tcal9539
> >     - const: ti,tcal6416
>=20
> Yes, exactly that. And you'd not need driver changes in that case
> either.
>=20
> Thanks,
> Conor.
> pw-bot: changes-requested

Thanks for the confirmation. I'll send v2 soon.

Best regards,
Alexander

>=20
> >=20
> > AFAICS the registers are identical in both cases, so this looks reasona=
ble
> > to me.
> >=20
> > Best regards,
> > Alexander
> >=20
> > > >=20
> > > > Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > > > Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> > > > ---
> > > >  Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
> > > >  1 file changed, 1 insertion(+)
> > > >=20
> > > > diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.ya=
ml b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > > index d671aaf83bb7b..ea8aec989a8b5 100644
> > > > --- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > > +++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > > @@ -66,6 +66,7 @@ properties:
> > > >                - nxp,pcal6524
> > > >                - nxp,pcal6534
> > > >                - nxp,pcal9535
> > > > +              - nxp,pcal9538
> > > >                - nxp,pcal9554b
> > > >                - nxp,pcal9555a
> > > >                - onnn,cat9554
> > >=20
> >=20
> >=20
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


