Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983505;
	b=gKWFEO3YUBB8EcJmbHnPGIJUiFzxRjM4rAacwbRboauvayrmFb2NcdIK1SJPFsWLMFx6
	 WxZfAxMtLhAWY2ErHNa+fRGYw7YD1fTBXul2ysvuTkk8pgbG7+qnLH4N6TvrEw182Q7oc
	 3Nip/ed1z/z+ygO+nAPFqEaODHeOpyIq6tkyq++miGDPubczUXQl10ZCFXrC7NPBCStUp
	 yUz4cH7bj41xVUNENTtUWjfZzFN04Vl/q9oLMb0sFMhnVCi1udopcQ/h6zIgKsrh0y28r
	 XpZSoQO0s5tzQSrtPwv+JuG9lMlwb67O3yYdjuNfxk0WmVnVUqlI+tBz1YGF+JcgFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s2jMqrEKr0KLhEYkQg8HKvMRqhfsM3DMiIdof8mpCjM=;
	b=xj20lO5s41EYJlJ+vlfmNKgxdZQxgDCT24j7UhrhLDpsP5SEjOKJKDTkLiKTV6Xz3kpM
	 i1wmS9k2BC0moFMY5l+0zB0q1be085ztVA0XYYE26g1WxgPZ/2VdZGkgsgQQqOwEKoQ+c
	 a2rzNCnh5B4ufA9fpLevQOPMCBE/EymzuRqFv5kz/5BdeN8DylP/LCkW38iNhl2nb5OeL
	 zzVmtv6ra8hkDNCbbLtWLCp0+KjNQRU+55MEJBdn1TBXSj0JIt4ULgPdbD9YNl+PXPKXH
	 2NjSU/ZwAcbzta1C1yc41HDYivn9XRQztIEFd6YAcsDn9PGTEhQtrPFA7P8/vwnG60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPAFd5yO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82237606A31A;
	Tue, 22 Dec 2026 23:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPAFd5yO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E776A1F000D9;
	Tue, 22 Dec 2026 23:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983505;
	bh=s2jMqrEKr0KLhEYkQg8HKvMRqhfsM3DMiIdof8mpCjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPAFd5yObuk1pfq6wsNPK8kQ9dgRH1N1r9/QCngawJ68wvDreSU2prwXtgLCyziD0
	 Ba5xe9N+ak93CrAE7iWtkJBtE6wdTWaeWA/fi6qUG8O9/KvUe82Ef2sB/nXhvn0QQl
	 I+1+x0dmJAurFCees82U+LkFTI86QJ+qm8jf9KVwj5edVdPvKI86qYpQUpi/We572+
	 HUVm/a/afHWCmbXPV2qmdG88uPosJtzGf0c+89rShhJ3oeJvzs0rfohQ1OU4B2pjxp
	 dSyH122HL9G5wq+jBWg55AZ4l1QrPXx4NeAVxdnjkiw2rZCnO1ncr2RCs+Jkhpohs2
	 ADMVtED+2NzlQ==
Message-ID: <sashiko-outbox-285152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus
 bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Johannes Schneider" <johannes.schneider@leica-geosystems.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com>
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
Date: Tue, 22 Dec 2026 23:51:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: i2c: max-speed contradicts
  serial-peripheral-props.yaml
- [Medium] dt-bindings: serial: serial.yaml does not allow i2c child
  node under UART
- [Low] dt-bindings: i2c: clock-frequency maximum contradicts 375 kHz
  divider limit
- [Low] dt-bindings: i2c: missing optional vdd-supply and wakeup-gpios
  properties
--

commit 9dd9bb23376002a4f1584721fbf8208a236932e9
Author: Johannes Schneider <johannes.schneider@leica-geosystems.com>

dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge

This commit adds the Device Tree binding schema for the NXP SC18IM704
UART-to-I2C bus bridge and GPIO controller, along with a MAINTAINERS
entry.

> diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/D=
ocumentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> new file mode 100644
> index 0000000000000..1fe86978e57ed
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> @@ -0,0 +1,75 @@

[ ... ]

> +allOf:
> +  - $ref: /schemas/i2c/i2c-controller.yaml#
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +properties:
> +  compatible:
> +    const: nxp,sc18im704
> +
> +  clock-frequency:
> +    minimum: 7353
> +    maximum: 400000
> +    default: 100000

[Severity: Low]
Should maximum be 375000 to match the hardware divider limit and the commit
message?

The SC18IM704 SCL divider tops out at 375 kHz (15 MHz / (8 * 5)), and the
commit message states that clock-frequency is bounded to 7.4 kHz to 375 kHz.
If accepting standard 400 kHz values and clamping to 375 kHz is intentional,
both the schema description and commit message should document that instead.

> +
> +  max-speed:
> +    description:
> +      UART baud rate to switch the bridge to. Without it the bridge stay=
s at
> +      its reset rate of 9600 baud.
> +    enum: [9600, 19200, 38400, 57600, 115200, 230400, 460800]

[Severity: Medium]
Does this definition of max-speed contradict serial-peripheral-props.yaml?

serial-peripheral-props.yaml defines max-speed as an optional cap, present
only when the board or host cannot run at the device's full rate.  Leaving
the bridge at its 9600 baud reset rate when omitted (with no schema default)
inverts that DT ABI contract and forces boards to specify max-speed.

Restricting max-speed to a seven-value enum also rejects other valid baud
ceilings supported by the chip's 16-bit baud rate generator (up to 460800
bps), where minimum/maximum bounds with a default would fit better.

> +
> +  reset-gpios:
> +    maxItems: 1
> +
> +  gpio-controller: true
> +
> +  '#gpio-cells':
> +    const: 2
> +
> +  gpio-line-names:
> +    minItems: 1
> +    maxItems: 8
> +
> +required:
> +  - compatible
> +
> +unevaluatedProperties: false

[Severity: Low]
Should this schema also allow optional vdd-supply and wakeup-gpios
properties?

The SC18IM704 has a dedicated VDD supply pin and an active-low WAKEUP# pin.
Because the schema closes with unevaluatedProperties: false, any board DTB
describing a controllable VDD regulator or a host GPIO wired to WAKEUP# will
fail dtbs_check.

[ ... ]

> +    serial {
> +        i2c {
> +            compatible =3D "nxp,sc18im704";

[Severity: Medium]
Will an i2c child node under a real UART controller fail dtbs_check because
serial.yaml does not allow i2c?

Documentation/devicetree/bindings/serial/serial.yaml restricts UART child
node names to bluetooth, bluetooth-gnss, embedded-controller, gnss, gps, mc=
u,
and onewire.  UART controller bindings such as fsl-imx-uart.yaml reference
serial.yaml# with unevaluatedProperties: false.

Any real board DTS placing an i2c node under a UART controller will therefo=
re
fail schema validation unless serial.yaml is updated to allow i2c, as done =
in
12d2a81c5704 ("dt-bindings: serial: allow onewire as child node").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222234237.4193=
143-1-johannes.schneider@leica-geosystems.com?part=3D1
