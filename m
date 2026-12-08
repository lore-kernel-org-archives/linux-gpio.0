Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.125
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713999;
	b=mwas89Gx1FS+n2qktqOC8c3jEdrJvFeYy2fqTNK0GYbInW1Oq6eglRXNXTeDUJw4bQTc
	 4VoadNX91yASnzwnvdpUx3BPb8tUFzjUSp3MIr94UeY9emSX+daCzlHhvsDMvPBiKnI0y
	 GdX0d5oKfzrhQrGk+AqXC7Uiiy2QqjuENyYjnB7+XnygbUbCMayHwhsYmkl852da/H5+u
	 XfUkX7MrxB0aZJLZX9h7Iz/m8TDDD9i723VhhOYyOLw+0WWX/mJ1XjY8gI5Zi7TRpOFR/
	 Hx/3ZqiqCwPy2YEHI1cFQf9qBeZGIw8qGNDd5u+EakdGts5/6PoNxAZf8oUa8/FXVBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713999;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nIUjgxrG2qrdF+RfDhPtFNmyL2cmWDuQq+kRSAlTz7A=;
	b=RBhl0iIOfTJErpzhTYqTk7l0sRHT9PBVaAEBv1F8OJJSwkn2q3FPTfXJVhL39BitUVTd
	 wO+V6n/MtJ0tcJ1Ls5ivrVcivtNjYTmipimv0+1H/SE9ZSKpQ2/NLNqogiZ21azpaXKqp
	 uinDXwwwpjcXo82ZkjKaIp+gWecvRdcpxREdKTWuOICOFd/gpHNUpmHDjswk2v2hId1jx
	 4Q+Vg6HcKwRoNNb3fvCcDVU6yWedoba44+VX6Vvnk1IbY8xAxScCZ7QWiU14kq4nX6EqW
	 wnZMscd2MVCI5JyLyj3/BDJQGKvIGwr521rmRkXuLFZxev47ec3sSO5kce3WfjIL8wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.125
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2125.outbound.protection.partner.outlook.cn [139.219.17.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF050606A334;
	Tue,  8 Dec 2026 07:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF050606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I1+lG3TYLlysOifZ1NXS/y6O5ZzRhl+6zsMEWl7pCmTeX6jldaenqmvCyPzFyN80e3NQJimZpqe3JIGp38bzfuX+vPDClAx+mU9PEbe+1ND13SzCXQyQLCZYSICo6UDkPXsDW9ML5hqHfJaLnwcrPzeIMNOeFVA4Sy36YHgcHQ4MCpvkajrh5npubazlAFmeZwu2kAsiQJAJthgHTSFkvw3CQZDbaAYa7qk2ruXLkjt1kAjRaONe1Lt0REmrpywaZ3u+nPwduZ96h5b6KkLlqxapmgtp4jXA7tsUKIncDVvTrmK8U0UBlawucnkNbvvHUGykoB0p+KFhgsyLYYDJ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nIUjgxrG2qrdF+RfDhPtFNmyL2cmWDuQq+kRSAlTz7A=;
 b=n1PLz3eZi9IVpwUAPJBkR60GrYERscIo2C7h2+bgm/Ra9u2Q+ZxvutmjLHQYoCZrCo7n74pZoEQjPGGfkYZO3Mv4C0FyAkC4wWknRb/Fh/4rtbaevVOSIpZHleJmrDmHudMw6bvj6+klr3j/MN5oBwiR/V58u+8GaGgKu32gnSCvRjvSa9VwYhWt9pX+c8qMeMcnEgdWLvE8eAvfELnd3lLrKO/RAHgG0ps8DOjfI9QzMe7lptfmQd5Z2DKrqHYezzKHtZMdvqKtcyLvnkmWFIlTV0D6V2sKMLH6eieR2CPX0L/xPP3fRoOdltjGVy8YcQPyWdDGLYgiYyZeYeIjGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1039.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:2::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 07:13:06 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 07:13:06 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
CC: Emil Renner Berthing <kernel@esmil.dk>, Drew Fustini
	<drew@beagleboard.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin
 properties
Thread-Topic: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin
 properties
Thread-Index: AQHdhSnVmz2mo+VaIUS/ll1qeoKTWLdSuvqw
Date: Tue, 8 Dec 2026 07:13:06 +0000
Message-ID:
 <NT0PR01MB11027F770F7D61A460887624E6562@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
 <20261206023035.36598-3-zhiqizhangg@gmail.com>
In-Reply-To: <20261206023035.36598-3-zhiqizhangg@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1039:EE_
x-ms-office365-filtering-correlation-id: b1b7d7b8-3ffd-40cd-b664-08df54fab52a
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|4143699003;
x-microsoft-antispam-message-info:
 TwkiIj4ef20gsf2tax8OhTgsfbFEJjYzxBkw5c4M25iDo+8ghtvCniJ5vgf2/acPPZjnG0Q4av511G0PHnY4xAxcaBjQJXOUWDBRXleUgzGn0NOf40JS7CcFW1zajuBmupwqUE3UKD4Fp6EmwfdwZ59mRLqhIGHiYDqRuN/EKnU5Ps36ySplBW7gvu9wry+2zQW6DEOZUXmxFdi4S1XPG0Y3+zpilsHJEPTfUTP05Y3zxF+PQeAkLPatGBajRXxYv6p9gXAkX/RGWDovkO/l4dTNQzaqIHOqE8EPi26VGZVtz4xpTsoBtINsOLwxh5IvkJex03p35Ea3qtaxuWSILUJpo3UkQYOUcUVR9xfT1yeVKf26/MOt4Ey6v9GfJFostKsPbjkYmKykq+mXhmUb6kP5Ows4iWJ6zZIAYlV6QU6uF76JEIVjAizWaaGvDTwAeKPs9onPDyHY0NlldLfEKvWo4zgfOK8NA6PKXwhZnZo9ZYPkCB5guG8fBGgJMeevkwxkK2R/BPxY5g0SFyrjVZ6ED4dKjhGXUOYZYrzp1rkx3owbPEJkQGwlqm/MFb2u
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?xWN6zSS3WZSgUbtGQDaqrDHvYDDsDfNJW223qKPpgONNu7wPWT4U+HUy3Xaw?=
 =?us-ascii?Q?g+NuDLO1MiUBXx6QqN9tTXUJlmZ1JQlksG57rH8UIh8bEB8a5ADu7WEfEXY9?=
 =?us-ascii?Q?4WdmXVM6tNpTc4rwbAxA7q3ZnDuDyXdWgqo+MzcV/CIKrU5FkPKbduLCxYb0?=
 =?us-ascii?Q?Bv3zWWDLWrxyRsOwNP6XFWcd8fu46ppSP1KeI98yR5aVa8qUCbNGGroObl0m?=
 =?us-ascii?Q?fZYiTombGtnKTsP7gMUcKP9bor/QiQV8exiSu4p6bTfiQt2qZeao6A1iNEeZ?=
 =?us-ascii?Q?gzeeeS+EErVu/gEmtrWA1COfG8Ul7Rhli5RGtzpUdAnNPDz2chS+WwoYWEz6?=
 =?us-ascii?Q?DcVADsTBP4AdgCXB+DWDrXGtIfxntYhmBmC+ryeqAeByMnjMzw4HQZUO2vps?=
 =?us-ascii?Q?NJ2zbVwr3/beuiQptFir6OT8ZCxY6GaIx3EZQBZbuDytH/WBy3JaTqPJL5rb?=
 =?us-ascii?Q?Omr6b8mhT3StO64w3NFXochT/ZwmgTN00kVY7ehb9nnS4tEB4SbWWYp3eNnY?=
 =?us-ascii?Q?VPDIcaHMgyr/wMMi2jBDhrOsI20MrSwrAiRnONBDVOkFebK5qN8Ut/4+jdPy?=
 =?us-ascii?Q?GQpmWlLaEo/XHG61CNXq0c33iJGlhlEijFUSXCVH6jePieZy0Mm6ly21ImxP?=
 =?us-ascii?Q?nSlO/bCs9y616QS5SVaveoB6oRxtN1Nw3oeTBPP11yS6gqzAWaMlmElJehe0?=
 =?us-ascii?Q?N95ZNXFqzEAifCx/9l6+ORDDUCoAGki86CxHTrj5nZs/5c1MR2D1ZYD9Ax6l?=
 =?us-ascii?Q?OsUxRGOZnCdiLBg8scbM10eCkvJwnp7vG784V+UdmhEvo1fXu0C+yZW7TXI7?=
 =?us-ascii?Q?3v6UuYJZvOhIpcivYBN0Xy/uvqOIL1aeok5lUs1NKy8e3pCzMdJC8S2kzZk/?=
 =?us-ascii?Q?XT8S7HsnEmc6HPrHh+V6zBZA5WMEnyV15dSxKgk3fjhLlu5nDYwUBshWcn/s?=
 =?us-ascii?Q?vOflv5K8LJ7QYRn1KW9+zt2Mq6UyjMyEq666hYmbJpMNzrvfUDLI+PHSn1qo?=
 =?us-ascii?Q?AbeIORUhBJt1+A5EH06e62ET9BT2a1sospZjHYRryhlDr/5efjAYOeXwh95k?=
 =?us-ascii?Q?6f0quLc0qEmIymT7ppbG9S6Oz6Xy4Lq5c0GCMnfLvGefZBPgpvoMiDd/nU56?=
 =?us-ascii?Q?2sKJ5Pl9SN8SiSdohv3IrNO4Rn3h40Ihr7t1+FXiqXFZu6UhyQCqsmR88/AF?=
 =?us-ascii?Q?RKH1QAS9NIV3HKsLv73Fu35tycrRP2uhWSg120gxicxOgfnfImDnpqcPhhv/?=
 =?us-ascii?Q?tyzdCIKro5Vpit9eXcvSyxilLKvvp0bdwKesGYjzTa2p/Ig06C5VknkLUgw/?=
 =?us-ascii?Q?ZTXNPtioMm/UBrHbBoyLgJXwAZUoO2yY5zChrMY+LnDzunJ+DFsLcCNs27Ba?=
 =?us-ascii?Q?ONOA4ULjfTBPowhJIP5H5NXPQKb+NBxrM85KB9M9XtNNc3P79kKiTAMeDeqv?=
 =?us-ascii?Q?SMdD/zOUgGOQWTGnuXvN4uz422xZpPxMkIoujwUXmXHOYrCi4pzervenjeHh?=
 =?us-ascii?Q?s9mJIZRTfPrqrkfZ9pO4+yC+x/kI8eJ+xyASfBJz2odVupAm4L9JAtwqVPAQ?=
 =?us-ascii?Q?TEZ8+t5QjyoweH1UH5Wq3MroE1dO/J9G28oDFpU1EjmWp6rsKTto2UTBfAtX?=
 =?us-ascii?Q?765dUWt20NnHCmVxany6cR1i0h0u+dq+K3OTwpcBwBVSVB0YhH1i+EMt44fO?=
 =?us-ascii?Q?MzoVbNbKx1eymkz/OTRoC3B66pWGHUtbvqZOFZninllMeQC0HNZgZslgoMLf?=
 =?us-ascii?Q?LSceGkp0AA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: b1b7d7b8-3ffd-40cd-b664-08df54fab52a
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:13:06.7848
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6B0eFAjPrJsKl+UA/bNN4WtOs2DMd9n4VQSa5xZ0wXs7KGe54r+evqaqrKkD71v8kKTQNWQhWf4Sr4efmBkNwOqUYrAmph29ZjD29N+88Xc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1039

> On 26.12.06 10:31, Zhiqi Zhang wrote:
> The JH7100 binding allows each pin group to specify either "pinmux"
> or "pins", but not both. starfive_dt_node_to_map() used
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error was handled the same way as an absent property.
>=20
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
>=20
> Use a helper to check property presence separately from array length.
> Reject groups that specify both or neither property, and require the sele=
cted
> u32 array to contain at least one element before sizing and filling the m=
aps.
>=20
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed the
> result.
>=20
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> ---
>  .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
>  1 file changed, 43 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
> b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
> index d89f6a4722..eea9e8cad9 100644
> --- a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
> +++ b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
> @@ -472,6 +472,34 @@ static void starfive_pin_dbg_show(struct pinctrl_dev
> *pctldev,  #define starfive_pin_dbg_show NULL  #endif
>=20
> +static int starfive_dt_count_pins(struct device *dev, struct device_node=
 *np,
> +				  struct device_node *child, bool *is_pinmux) {
> +	bool has_pinmux =3D of_property_present(child, "pinmux");
> +	bool has_pins =3D of_property_present(child, "pins");
> +	const char *propname;
> +	int npins;
> +
> +	if (has_pinmux && has_pins) {
> +		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and
> pins set\n",
> +			np, child);
> +		return -EINVAL;
> +	}
> +	if (!has_pinmux && !has_pins) {
> +		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux
> nor pins set\n",
> +			np, child);
> +		return -EINVAL;
> +	}
> +
> +	*is_pinmux =3D has_pinmux;
> +	propname =3D has_pinmux ? "pinmux" : "pins";
> +	npins =3D of_property_count_u32_elems(child, propname);
> +	if (npins < 1)
> +		return npins ?: -EINVAL;
> +
> +	return npins;
> +}
> +
>  static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
>  				   struct device_node *np,
>  				   struct pinctrl_map **maps,
> @@ -491,21 +519,14 @@ static int starfive_dt_node_to_map(struct
> pinctrl_dev *pctldev,
>  	nmaps =3D 0;
>  	ngroups =3D 0;
>  	for_each_available_child_of_node_scoped(np, child) {
> -		int npinmux =3D of_property_count_u32_elems(child, "pinmux");
> -		int npins   =3D of_property_count_u32_elems(child, "pins");
> +		bool is_pinmux;
> +		int npins;
>=20
> -		if (npinmux > 0 && npins > 0) {
> -			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both
> pinmux and pins set\n",
> -				np, child);
> -			return -EINVAL;
> -		}
> -		if (npinmux =3D=3D 0 && npins =3D=3D 0) {
> -			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither
> pinmux nor pins set\n",
> -				np, child);
> -			return -EINVAL;
> -		}
> +		npins =3D starfive_dt_count_pins(dev, np, child, &is_pinmux);
> +		if (npins < 0)
> +			return npins;
>=20
> -		if (npinmux > 0)
> +		if (is_pinmux)
>  			nmaps +=3D 2;
>  		else
>  			nmaps +=3D 1;
> @@ -524,9 +545,16 @@ static int starfive_dt_node_to_map(struct
> pinctrl_dev *pctldev,
>  	ngroups =3D 0;
>  	mutex_lock(&sfp->mutex);
>  	for_each_available_child_of_node_scoped(np, child) {
> +		bool is_pinmux;
>  		int npins;
>  		int i;
>=20
> +		npins =3D starfive_dt_count_pins(dev, np, child, &is_pinmux);
> +		if (npins < 0) {
> +			ret =3D npins;
> +			goto free_map;
> +		}
> +
>  		grpname =3D devm_kasprintf(dev, GFP_KERNEL, "%pOFn.%pOFn", np,
> child);
>  		if (!grpname) {
>  			ret =3D -ENOMEM;
> @@ -535,7 +563,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev
> *pctldev,
>=20
>  		pgnames[ngroups++] =3D grpname;
>=20
> -		if ((npins =3D of_property_count_u32_elems(child, "pinmux")) > 0) {
> +		if (is_pinmux) {
>  			pins =3D devm_kzalloc_objs(dev, *pins, npins);
>  			if (!pins) {
>  				ret =3D -ENOMEM;
> @@ -562,7 +590,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev
> *pctldev,
>  			map[nmaps].data.mux.function =3D np->name;
>  			map[nmaps].data.mux.group =3D grpname;
>  			nmaps +=3D 1;
> -		} else if ((npins =3D of_property_count_u32_elems(child, "pins")) > 0)=
 {
> +		} else {
>  			pins =3D devm_kzalloc_objs(dev, *pins, npins);
>  			if (!pins) {
>  				ret =3D -ENOMEM;
> @@ -579,9 +607,6 @@ static int starfive_dt_node_to_map(struct pinctrl_dev
> *pctldev,
>  					goto free_map;
>  				pins[i] =3D v;
>  			}
> -		} else {
> -			ret =3D -EINVAL;
> -			goto free_map;
>  		}
>=20
>  		ret =3D pinctrl_generic_add_group(pctldev, grpname, pins, npins,
> pinmux);
> --
> 2.54.0 (Apple Git-157)

Improve property checks. No functional changes.
Looks good to me.

Acked-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal
