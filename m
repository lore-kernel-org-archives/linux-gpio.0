Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205055;
	b=JdqNm38WrPdipI9sbkpn1hfdzufjlfgA92VGj1VmKU6gGBRz9uNmlvkBF6OUgtQKts6W
	 OWXPuUTqB3HI0EWHG0xAiDOBNXgbxibM+UGAMTeXdWAsqZex2cDWJOMg3dOET5cPW/NOX
	 pGTEJg4Tbq1AXH0OdhWdqTWtpG3/FHy/cfbx/MLTJQQwlgD+k8moQ2OqESR9hysVgiDfk
	 VmExfD8n/Ailjq+XkDYdY77ofrjWFHW3myGquL1oM2JanELVFC9m/KNkvI36iwHcNUZ2w
	 ukkY6U75WbyzDp3tgvWweSrc5soq8Boe/CYLXvfuEn1bJeAKuNNbPDKT4AsY5BBqhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nVWUV+esR1a1pEcM+wXWUdj9JJc6+2GkENClF5l0p2Y=;
	b=wMoci/5sIbzGO6bnemaqy3OGPr0mN6cgturECH5gePpATfV2DPfD6JvV9GFxuxu8KPq6
	 +FtR/4WRX4tPhAFJ2BJRaJW5hRFNrw6z3kPhCFsJqoM1QC7i60jnNH/RYW+vFLS5Zv6iw
	 mvYMSiQLxabmsHhUvuqudL3Z1hrG9gv6nEK3Mc9sRxhxUoiBaDPslZvdV+Mu9SIN8cF1T
	 uJH6u/E5yuILvA+Dirp6r0rA1smlK0INhhBgZ40ZTDKHxgVqXIKgS/KUnrivTIux3NqCL
	 ZZ/zTy1KR8a0vrwGG9K9BONotfBTN3NvKjI7zYM1eVznvA9cOYIAdwm/1kz2qQWb5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTnabEqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76D4606A31A;
	Wed,  2 Dec 2026 09:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTnabEqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C411F000C1;
	Wed,  2 Dec 2026 09:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205055;
	bh=nVWUV+esR1a1pEcM+wXWUdj9JJc6+2GkENClF5l0p2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nTnabEqkbfKP2qneuja98/DhcMrrxyDdnaaMRWVk6j5BGR9klnybRzvyUq852rlAd
	 1ezfs3TvSRfq7H0szr5oxLsUcKSpw7jFF0JvTrgi5/PO6x/iiwNiooCimrtDBMHK5h
	 TAGDObuOETbIU567Pl2kn7vptLJxSGueEkGM4qvO1n0CEGZv3fwLkjVGwACw1tnq4b
	 Po2+dqYDjqhZExHGBfnc6zj7mFZ5oOfI274bjjgiQC/La+D+apNYL4TZx9yjVREf7f
	 lN5idq11nivdlDhJF7VwDBOTv6j9ueKXKEZD0zFiJKmzqhAEp1EZG6V/5rjSoUjuM6
	 dpNMJVA5/sdeA==
Message-ID: <sashiko-outbox-245365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] pinctrl: imx: Validate pin_id in
 imx_pinctrl_parse_pin_mmio()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org, imx@lists.linux.dev
Cc: Frank.Li@kernel.org
In-Reply-To: <3ff7bc09afe8aee89aa7ddc76acd1a0cf4e1dc87.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
 <3ff7bc09afe8aee89aa7ddc76acd1a0cf4e1dc87.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:50:55 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] pinctrl: imx: unhandled errors in imx_pinctrl_probe_dt() [1]
--

commit 6b0819d145656fd0c5efa904a33b1bacd1462e80
Author: Lee Jones <lee@kernel.org>

pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()

This commit bounds-checks the derived pin_id against info->npins in
imx_pinctrl_parse_pin_mmio() and propagates -EINVAL to
imx_pinctrl_parse_groups().

> diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/fr=
eescale/pinctrl-imx.c
> index ebcce9aeac8c3..0a825f58448f9 100644
> --- a/drivers/pinctrl/freescale/pinctrl-imx.c
> +++ b/drivers/pinctrl/freescale/pinctrl-imx.c

[ ... ]

> @@ -611,10 +621,16 @@ static int imx_pinctrl_parse_groups(struct device_n=
ode *np,
> =20
>  	for (i =3D 0; i < grp->grp.npins; i++) {
>  		pin =3D &((struct imx_pin *)(grp->data))[i];
> -		if (info->flags & IMX_USE_SCU)
> +		if (info->flags & IMX_USE_SCU) {
>  			info->imx_pinctrl_parse_pin(ipctl, &pins[i], pin, &list);
> -		else
> -			imx_pinctrl_parse_pin_mmio(ipctl, &pins[i], pin, &list, np);
> +		} else {
> +			int ret;
> +
> +			ret =3D imx_pinctrl_parse_pin_mmio(ipctl, &pins[i], pin,
> +							 &list, np);
> +			if (ret)
> +				return ret;
> +		}
>  	}
> =20
>  	return 0;

[Severity: High]
This problem wasn't introduced by this patch, but can returning an error
from imx_pinctrl_parse_groups() leave a partially initialized group
registered in pin_group_tree [1]?

imx_pinctrl_parse_functions() inserts grp into pctl->pin_group_tree and
then calls imx_pinctrl_parse_groups() without checking its return value,
and imx_pinctrl_probe_dt() likewise ignores the return value of
imx_pinctrl_parse_functions():

drivers/pinctrl/freescale/pinctrl-imx.c:imx_pinctrl_parse_functions() {
	...
		radix_tree_insert(&pctl->pin_group_tree,
				  ipctl->group_index++, grp);
		mutex_unlock(&ipctl->mutex);

		imx_pinctrl_parse_groups(child, grp, ipctl, i++);
	}
}

If imx_pinctrl_parse_groups() fails before allocating grp->data or
grp->grp.pins (or if a later pin entry fails after only part of the group
is populated), probing still succeeds and later group activation such as
imx_pmx_set() can dereference a NULL or unpopulated pin array.

[1] https://sashiko.dev/#/bug/linux-70c60bc4-5868-4c94-b1bb-7073f7a3316c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796203691.gi=
t.lee@kernel.org?part=3D2
