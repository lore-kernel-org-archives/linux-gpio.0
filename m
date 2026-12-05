Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453614;
	b=N38TAA7B7zlGWnoZQFWVRcIrSeuF7s+/KrJ5Kf6QTZwtYrtkjCcH9p3cRAZh4KuMNESe
	 HAR1Q2U3B+V4A4wr+ZB5lxWQDjBASFg9JoHz5iTBW1XfMASG6eGVUNb3nYWODA8n/GbGM
	 gyDIexGqFNa9ZcBsYT8YqiBhmTWQCO1R6JvdcSoEVW4qGeWk+rt6XFXSWV+nUglm+WtBN
	 LVC+r1aH6n2jqXQH7jNos1j+9LPMmF4iZ2Mu645YFhyyU4WnszUsepBkWbJFL1CNBg9Nr
	 RDJgGMjh/A66SFQKzJevglJwWQw87lW7+utU7MrcfnmXZWgx/ptu3i6hkluMjQerd0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dyL2ISgHjhN5rU5fIeYO/Dz+CPktnZrtf2t71Jf8PZo=;
	b=wTq0t/r4vDWUG2t53vrsXbrLy+dEm+oLMlcyl3W3sH9FK7xWB7tyqCjL7Ig+3fEoMXyT
	 XfJVjh5gxjB1AlmkW2jNjXgii9tEhWOUkJ5dx8nLgl+0sZtOEHSUQYoSl/3D6w5oPoPon
	 F8k59rQRsCZN/u3jTrhVOurEuOLB/6x/3q3ruGYCTDeNZK70kmAdovvOfsnZOwuEfB4/q
	 fulUuJb5YufN+zFpW+Om0KL6rw7VPtLEGLeHx+vQ6Rg5AjqlZpTU0rHyyn4/Q4WB2ZpJm
	 OYx6sHw2O+rnrA6SRw3qU31PqQAM3211NsFEoiJI3LKOO1PaZHRbhltd8+y7qEWrTRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=braZsPO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28F8606A322;
	Sat,  5 Dec 2026 06:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=braZsPO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70CD71F0092B;
	Sat,  5 Dec 2026 06:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453614;
	bh=dyL2ISgHjhN5rU5fIeYO/Dz+CPktnZrtf2t71Jf8PZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=braZsPO4dGj7fN1EPDhFd4wyr/oicrJisTjfu5TED/iv/AjnDOw1RD9Jz4g5kkHH8
	 rvZ9PkmzhpXVEzEXUfkdD64I3pEMc7Dk8q3clkSWKLrW9Izgpy4mLylTIHGZjBf63N
	 DwUbpwW1UuC4eqDe+e7HKZTqR/+I9ntIkAbGGJ/GADWHywFwyHIldeRcVcYDk/ldhE
	 E6rh2rOFcYhO8jNzWiVWxdR1IbRmbCBeLtbuU90TLAEC2RFfYe6z/iiBcM7PZuDlA5
	 Ekxz3/e99yqlHSFKNm9tU/rrJWBE5QHPailXJLg7mHnaQeAmb+8/SQm5nJC710MljE
	 uBXqBU0UZhziw==
Message-ID: <sashiko-outbox-251157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] pinctrl: max77620: Fix firmware node reference
 count underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-6-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-6-8589cbd35fb2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 06:53:34 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: max77620: race on shared
  max77620_pinctrl_desc.fwnode in probe
--

commit 8034ada881c8b38819a53fada36d048098ce2cf3
Author: Dmitry Torokhov <dmitry.torokhov@gmail.com>

pinctrl: max77620: Fix firmware node reference count underflow

This patch drops device_set_node() from max77620_pinctrl_probe() and
instead passes the parent device's firmware node via
max77620_pinctrl_desc.fwnode.

> diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl=
-max77620.c
> index b181cde6d7c5e..27e0fe9adcc92 100644
> --- a/drivers/pinctrl/pinctrl-max77620.c
> +++ b/drivers/pinctrl/pinctrl-max77620.c

[ ... ]

> @@ -572,6 +570,7 @@ static int max77620_pinctrl_probe(struct platform_dev=
ice *pdev)
>  	platform_set_drvdata(pdev, mpci);
> =20
>  	max77620_pinctrl_desc.name =3D dev_name(&pdev->dev);
> +	max77620_pinctrl_desc.fwnode =3D dev_fwnode(pdev->dev.parent);

[Severity: Medium]
Can concurrent probes race on max77620_pinctrl_desc.fwnode?

max77620_pinctrl_desc is a single file-scope static struct shared by all
instances bound to max77620_pinctrl_driver.  Since both max77620-pinctrl
and max20024-pinctrl match this driver, two devices can probe in parallel
because the driver core only takes per-device locks:

CPU0                                 CPU1
max77620_pinctrl_probe(devA)
  max77620_pinctrl_desc.fwnode =3D ...
  devm_pinctrl_register()
    pinctrl_init_controller()
      kzalloc_obj(*pctldev)
                                     max77620_pinctrl_probe(devB)
                                       max77620_pinctrl_desc.fwnode =3D ...
      fwnode_handle_get(...)  <-- gets devB's parent fwnode

This causes devA's pin controller to bind devB's parent firmware node, or
trigger a use-after-free in fwnode_handle_get() if devB's parent is torn
down concurrently.  Copying a const template into a per-instance
struct pinctrl_desc in struct max77620_pctrl_info would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pinctrl-fw=
node-fix-v1-0-8589cbd35fb2@gmail.com?part=3D6
