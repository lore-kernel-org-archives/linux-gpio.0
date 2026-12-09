Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798367;
	b=Tbt0REyP6qt6Ssw7cMuJsBG9E571a/VkyNMAL3jbn1t5+YOV6kl0akS9z9bTsjqLyvSX
	 WfsjUbzAAfE9g9SmWeFjaPYqYfuIEgxQIfyqHGIs4Gkr2pLd35sJeflcaY5raj/T71H/6
	 mmr5EkdEuHdCVAHj1OFP+AQBOh8fgrFbDgvrnBhfyXNZ5v3LcmJ/LLhcObc9o7leZwZwx
	 0nwGGR44TMET3fFXg7TqPkKFT6Ix6FeHSmtLpmmZZhhPxOs57/K/0fewU8oLtdZSCc6At
	 mlXBWgkPhm4/5tqj40myO2oVnbhioLDilBHZiuyAKdYurW6/hpBocqZ4TWfxeNM3ZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798367;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=zRdXCzj5vNzafWvMDccnJIY4j6kQCPSTEKOiHISnhr0=;
	b=P/JyIQ0Z8qQaiUQqyUHYXKwtwg3sREclseJRsi7imxmPRjeYzCRoXg4WKTbWtuq1+1w0
	 OsxoUbq+4nD97JRuHicIX8hhECuaD696I/YS5YDMY2KLv9zy97BWrc9MjnMAuHmsQ127u
	 Tu2ej93rgHcyvb0O0Ydn+/R2mt+oi09CwoEKx0iffqsJbNhfh2s89uxqCrIGDi2kGe7fq
	 VB0qbsRJ5TBVWGxRpVGNMrVnvNdllDJZYKNqP0Nj0g5pWfPdwTzthvYYOy3fYPTth/cqC
	 TGDQn36cHGKU/XYTDDgxAtmz+t7KiQC/mE8PmJLSkl5u0EmUJPCUgBUbpw0FOOR73/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=cYyt0pvO;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D777D606A32F;
	Wed,  9 Dec 2026 06:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D777D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=cYyt0pvO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=zRdXCzj5vNzafWvMDccnJIY4j6kQCPSTEKOiHISnhr0=; b=cYyt0pvOcQ1qQfwDVcgO7HGJL8
	CRxIzuntzwVdVdjXkBp66tr8tOy++P2itIiPV3pZhN2NpeX/pF0BND0Enmn5wuBu/m7SnP+xV0Drn
	/aL7dVwL9eXkVv5QOx8zTqxocF+mZufKYYGJ9CNc3MDPacRFDP+HR+fDa30koCkbFH3CYtnD7QlZG
	rlZN9ZIw9Z37SiCoWW3W3UtNsK3QMTBNIGuhdtlz5GmJw5OHkGs5ry4JP7DTTaOCHDxRupu23odsE
	jez662KB3egCwC4NRfhh2ygjW8WphM0rdV0Qt09iZqc9Q6+Fx0uJQyRJIknv5LnTJZRxMcM1Gier+
	rxE1cmJg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xbBKm-0009K9-1n;
	Wed, 09 Dec 2026 07:39:24 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xbBKm-000HZ0-0U;
	Wed, 09 Dec 2026 07:39:24 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Date: Wed, 09 Dec 2026 07:39:21 +0100
Message-ID: <7227808.LvFx2qVVIh@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261208-difficult-graveness-800c2018d619@spud>
References:
 <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
 <20261208092158.1474516-2-alexander.stein@ew.tq-group.com>
 <20261208-difficult-graveness-800c2018d619@spud>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Hi Conor,

Am Dienstag, 8. Dezember 2026, 20:20:25 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Conor Dooley:
> On Tue, Dec 08, 2026 at 10:21:54AM +0100, Alexander Stein wrote:
> > From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> >=20
> > The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
> > PCAL9554B/C types.  Document the "nxp,pcal9538" compatible string.
>=20
> Why can this not use a fallback to an existing device? Ditto for the
> other comatible you're adding in this series.

You mean something like this?
=2D items:
    - const: nxp,pcal9538
    - const: nxp,pcal6408
=2D items:
    - const: ti,tcal9539
    - const: ti,tcal6416

AFAICS the registers are identical in both cases, so this looks reasonable
to me.

Best regards,
Alexander

> >=20
> > Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> > ---
> >  Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b=
/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > index d671aaf83bb7b..ea8aec989a8b5 100644
> > --- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > +++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > @@ -66,6 +66,7 @@ properties:
> >                - nxp,pcal6524
> >                - nxp,pcal6534
> >                - nxp,pcal9535
> > +              - nxp,pcal9538
> >                - nxp,pcal9554b
> >                - nxp,pcal9555a
> >                - onnn,cat9554
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


