Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924854;
	b=UM6pYYAycWbZ+W0RMK4QUD73yMvRiS/SRuSDUY59vNVU7P3s/fhMhlaJEqGI7dMFQkPE
	 6qe41vam3mOTYnGDKGKnBlEiJp+LWVHsXsmPy/N0Ycc7AZWDm3+l/0UrVEs11Qf+5U496
	 IAuVtPAyFIOVpQI5A3B0ufWga0xi12C2xT2qv+9MIVcnUeSJQdFR4EaAlIph9V+msuEue
	 FKbpi5amQuiBXu74ozFPFioiFi5WTnOqbeO4mg3Z6dhtij6QxM3nShw0fGUX8ADdGa/w0
	 pXIQGCICx8z8PF0JHHrZ5HxHaS3h5T9w9RQqj0QJTZu+Q6KeUpwbwnTEnLQHfPC896g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPY3y0nsuKe9n4Z0vQV6utlYZcEnXDOt+/U0dAMn20g=;
	b=Q+iz2QqrhUrsJyxvj7EAV9r6HfEzrWZCC62VwPsdmcBWLPYvx0K/dOnMJIgvrhMd02lG
	 R4/M8MrCQgIlQj/mZfIl/Ddv2/dbGrc0pgzPswq3INUly6CHdVGXzUdTLFQsk3BsuKEPp
	 /VbeWmuGf7OPAkM4JMQZtIVPc0dtG1OP+YG+yyWpb/XgYY0eZQf4bcl/yM26bz0PBzUHm
	 KBqFDrh8qOTMarBz4lIh1Nw2zQ5whM0b7v14S1y7y+iRVSb+7Q0u7ooUr7CqiL9pbyLaW
	 uXwem9JQhxfNc84fwG3nLhl8SqNMy2g6IKrzJLsBJqZULAlY6+5Ee5vGC9/x1NW8EhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWR+aEgn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84A1606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWR+aEgn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E1A1F0092B;
	Thu, 10 Dec 2026 17:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924854;
	bh=fPY3y0nsuKe9n4Z0vQV6utlYZcEnXDOt+/U0dAMn20g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XWR+aEgnbuCAKcYMNuLU4b8lZKToWjo9+/uwYCV6vNlwSjVkoA0t1cXhuyv/srAtp
	 svm89/uVVm2PLA0v9PxlXWbT2zYFX2c5lg/58Ctia7l8MRK45GHPhVyMDYU7TlD5II
	 xdzLl/9x6JcLYL+31elT6kAqs9/bI1qwAvqVaysxFXOuIRJ6FKfEE1qcKevsDf6aW2
	 wjVI9DebZC9N8MHb6wY8K3Rv6b6dMCD8HSW5gOtHV5MptHXR5DqCeRpQhuRWEYvW+7
	 oj8Ou4GOOnRFyEkig2N0sjEVVxzITCTlZogMoh9Qvi4/XPhwuY5cLAlpUEJulyWoxl
	 kdgA4hRooGYQw==
Message-ID: <sashiko-outbox-261776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] pinctrl: berlin: link consumers to their controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210170630.7887-5-jszhang@kernel.org>
References: <20261210170630.7887-1-jszhang@kernel.org>
 <20261210170630.7887-5-jszhang@kernel.org>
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
Date: Thu, 10 Dec 2026 17:47:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: berlin: link_consumers races with unbind in
  pinctrl_link_add()
--

commit 8164f58d23f0bb7260a95e1b4e68288c06fecdc2
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: link consumers to their controller

This commit sets link_consumers in berlin_pctrl_desc so the pinctrl core
creates managed device links from consumers to Berlin pinctrl devices.

> diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/ber=
lin.c
> index e6fd2092b29b4..27b401e0c7f1e 100644
> --- a/drivers/pinctrl/berlin/berlin.c
> +++ b/drivers/pinctrl/berlin/berlin.c
> @@ -453,6 +453,7 @@ static const struct pinctrl_desc berlin_pctrl_desc =
=3D {
>  	.pmxops		=3D &berlin_pinmux_ops,
>  	.confops	=3D &berlin_confops,
>  	.owner		=3D THIS_MODULE,
> +	.link_consumers	=3D true,
>  };
> =20
>  int berlin_pinctrl_probe_regmap(struct platform_device *pdev,

[Severity: Medium]
Can enabling link_consumers race with controller unbind in
pinctrl_link_add(), triggering driver-core WARN_ON splats and leaving a
consumer with a dangling pctldev pointer?

For MFD-created Berlin controllers sharing their parent's firmware node,
fw_devlink does not create an upfront link from consumer C to child
device S.  Instead, pinctrl_link_add() calls device_link_add() lazily in
pinctrl_commit_state() without synchronizing against pinctrl_unregister():

CPU0 (unbind S)                 CPU1 (probe C)
__device_release_driver(S)
  device_links_busy(S)
    status =3D DL_DEV_UNBINDING
                                really_probe(C)
                                  ...
                                  pinctrl_commit_state()
                                    pinctrl_link_add(pctldev, C)
                                      device_link_add(C, S, ...)
                                        status =3D DL_STATE_SUPPLIER_UNBIND
  device_unbind_cleanup(S)
    ...
    pinctrl_unregister(pctldev)
      kfree(pctldev)
  device_links_driver_cleanup(S)
    WARN_ON(AUTOREMOVE_CONSUMER)  <-- splat
                                  driver_bound(C)
                                    device_links_driver_bound(C)
                                      WARN_ON(!CONSUMER_PROBE)  <-- splat
                                      status =3D DL_STATE_ACTIVE
                                  ...
                                  pinctrl_put()
                                    deref pctldev  <-- use-after-free

Because device_link_init_status() sees S in DL_DEV_UNBINDING, it creates
the DL_FLAG_AUTOREMOVE_CONSUMER link in DL_STATE_SUPPLIER_UNBIND without
blocking unbind.  device_links_driver_cleanup() and
device_links_driver_bound() both hit WARN_ON and leave the link active.

Consumer C also stays bound with raw setting->pctldev and dt_map->pctldev
pointers to the freed pinctrl_dev and module-owned group data, causing a
use-after-free on later state changes or when C unbinds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170630.7887=
-1-jszhang@kernel.org?part=3D4
