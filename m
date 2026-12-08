Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713133;
	b=M28bL+NBqGtcrNFmnMlGVNFAllzSFLIeN6Bg5PrhZ2m13ijhasVaATKMUHrFCqDG87mP
	 nTOIvix43C9Ge+R7tEcncHJd34QxEWHr7oFf7Jj0FH3ZxBcJXr5lcZogNleO2M0yen/Ew
	 UOcq2698QjfGF68yas2qyjDOIeH80Q+ycY6ARvDlyNlIKhVob96zbZqqocD2/GHNQzTXm
	 nVYZk3q3LprGHLuzLIkxztbptmEy329MaLlNhSesF72pcU8XoKMNIOSWGBg7cTpInWKCE
	 VokenLnehQ8/EblQiQr841+ar9l5FHU87QVAZC+vNv/pwwV/b6gZBm8QbpSzbUWk+Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713133;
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
	bh=FuhXSZFASCMk+MefgCoRzS6SGgxjmqvJ1o6IaY4wgXo=;
	b=kWWM2hEci5ojL4zfFpKfX5hD46Qe0tiotWTTIZ7QZPOJP5DSLg4cNo7fWSEDKFftSJ/T
	 c/pDDDu4YPXunyNXBzFrCbtO9osRqveIXaF04do2UfDGNeC39R2p3fXv0KkEmRTHU1082
	 eV5aQoN5TIaGh+/IHb4iGvO7/IE5+tGo6EI5bxT0kSkKbnZpY95Lws/Q3ZQ2UFKvtuNOS
	 lBZnoRw4Ghhd1H9ApLvboHDRn7/87PJbSN20gQ26MC8n4YO2UKOpthfAf6+Uzk+XQN0q+
	 f3zzUyShbXcBqnC2bgoTz21Vyi9jifvw883q8QLFVkvMxN+pY/FsMD6kq2NawWTacAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2123.outbound.protection.partner.outlook.cn [139.219.146.123])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F484606A31D;
	Tue,  8 Dec 2026 06:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F484606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Iv6p3M91Xvy7SeMla6au/CqAeWhjURbvCOSGZKhih/5emSkTHgABMePozOizaIU4Hp7yAfexVCf94Ddsbo+0xQWFj0SEVvlE9qU6fyJESITjWR+cWu5YYa2O4Bn7Oj0EF/aYXXyn148phK9pHFPRQhSYk03aFoVzwVqxA35qkl4shD2Ir03P+siSi8QY0PGdWbSeg6drQXo4gbL3GbhAgzXH5V5Z5qf6o/B8gzGytdKl8Z8/6kyo6J76AGnWEGQCsgv0Eh3ZUAafLtkmvTMkAw3Y2JOhkaCboSq3nKMLlAiUCMDURQVCyoBblWFHgdNJh4kEw2rzdY5jm2VfFmtrpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuhXSZFASCMk+MefgCoRzS6SGgxjmqvJ1o6IaY4wgXo=;
 b=O7X3woSQK/ifYVhPdbaS9wrdLStqsvNPW/lSbPscZL9W8YEr9wGY9XL9wvRdncTLfDNwBpj5ME1b7l0JL3tYakGZfJMpbcf/MQVJ7MkgkZhkkjPSI5bzSFxxkdfToQnh6LChTAeHUutBAGGaP9xGDUhHR7HxVJrBJTbVEDcylf1kY1JrNeIMAxgKfEh25IrWpgeVgXmtnYBxccrDy3uafMWVhJfzJhaAimK/nqFlnhM/2eKAk6dJp9onKwK4/53B1KJ8Pw2UeSkSxbbFhqm0AP+vwFaJqJzKlwoaj+VpZK5icHMCQ33rQPqNEECDknYKR8WAwUm0Rp469jYqn7B78Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1136.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:d::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 06:58:34 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 06:58:34 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
CC: Emil Renner Berthing <kernel@esmil.dk>, Drew Fustini
	<drew@beagleboard.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] dt-bindings: pinctrl: starfive,jh7100: Require
 pins or pinmux
Thread-Topic: [PATCH v3 1/2] dt-bindings: pinctrl: starfive,jh7100: Require
 pins or pinmux
Thread-Index: AQHdhSnSmyhmBhnPsEuRf9E9FF2eDbdSuAlg
Date: Tue, 8 Dec 2026 06:58:34 +0000
Message-ID:
 <NT0PR01MB11021A7F6E5A72D54FB57B84E6562@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
 <20261206023035.36598-2-zhiqizhangg@gmail.com>
In-Reply-To: <20261206023035.36598-2-zhiqizhangg@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1136:EE_
x-ms-office365-filtering-correlation-id: 8ed06358-28f0-494e-26f0-08df54f8ad5e
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261009223027099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 n4jvvWmg+mEEjjl7RKS6bMepVZRz9ppwz0NVoQq3xjBCQ7IVgr8MJlMquIxpS7JwOXT5Im0AQsnEDx7eihLfHcLUR74bOWQLL67E5uHFs5NwJuOwZxkKk9aEkfEAc9YLGtE3wie3pKsHidMSmXCAwbNezCrrN061+uZMama0Oj3LUQhdmJfdI7qBuZQZcSpfyFEAR52yI8ndzQfLy03vnLWZTWPiCdet10XosctBykRU9zuoJh7RUgzyYJZzgZj7tjwkxxwZqMtJovL2+YcGGRL59l4p/y9UHgso04ZiHqCf1J02mHOAYN2XlJyadZdHXFjK0+NFl6VU70DClSwAIzoq5Mt01AfOIR8KVU1i4Lr/QfvsL36ELe2v3DDsFHTt/+GpRxS4cVjnV6rPLoBNpIXjF1hUxVQcqUf4x8psrbrPxX3+NVh5A33mUxqv84LN8PyDMNW4iM4tS7iDD5FRO4+I7Zz6pDobbc7ISClHcQ2G/exSwMK5cMEFyl3WRn/M8czuTKf2GY1ZdL96b6UtSShEq5OT/HkeMLYFJDDGVaI4m/EqrIis1s7Rt3JN4NhD
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?kfV4FgVGg3N84eA44Imb69hmPtMq3uBo0J5ESPBvwTYjdb2sjm3bEsU7jv7L?=
 =?us-ascii?Q?NZQxd9dTMRekGD8LMdmYp9LVsGfXWFKxLxUhAJUjKQIk4gU62nR70ygiTY/w?=
 =?us-ascii?Q?WtrE/vxi1b6HIVA3F6ynLuwc7cwrhIlFMCp46pr0zSAYwVqoT6H13qnkeDbf?=
 =?us-ascii?Q?+ZGufq05HDHnw1dRnOhDydYgCpKaTTa6JqG/CYUdX3pGZCjLtY+44JzAwAJc?=
 =?us-ascii?Q?m4NYqtPeIVuVQfy51qzvpFE4G19sIiAt1x23ERT/jx8OIhdhnPoG11dfbUz1?=
 =?us-ascii?Q?MwO+I9AaVm1s6EUdyP55agoz4eoWN0MCu2aFCaVUy7SHkf9Ts51cd85WHtCM?=
 =?us-ascii?Q?r+YKAzqa9s9O/JR/pQYjK85Eokp/vwgHOO8JltUdFC/OqDJMisKp2fyRfzGB?=
 =?us-ascii?Q?dLioB5701tZ9z2P9sJpcwxi5xF8h6HH/qsefvIYa16Od12TJtsbfC70sAqvb?=
 =?us-ascii?Q?1l+l+rtlAesw3KzmP9DFcFjB/PJTzjREYOnvAACc1xW9N+DGVjgocvMB//VX?=
 =?us-ascii?Q?kDYgWm9GKzvbQ7LcVZl2ranySP/RWpWvWLpST7WQoV9bjSVV7AgCHbTIFPlN?=
 =?us-ascii?Q?D5p0Vch56tor4WWtPsEftMU+NvbvMFfAQWhzcB3O2YwrsF0eDsfMZewjxsCQ?=
 =?us-ascii?Q?qF1uD9vvtSA6gLUGUrvqwPotjDNrgXOLxVg9IAWHx6ZlIwE6d7LiQzQ0rEOt?=
 =?us-ascii?Q?OArwMR72uBwuc5rODf/Z81knvogPZdtsRI9ipS92Eh4LMQlqtwTMWEqpmC5G?=
 =?us-ascii?Q?tgSGXZvvRRYvO/ttIbc1EACHX6VzJlsC2Q56/HB88fVTDnbKbNfhQCS6JLL4?=
 =?us-ascii?Q?RHf+h2M5Zx39Sr2dnOjvOkkLLHaLt2gXGUO/pk4yqwTc2nVGnQQLK5wTGO4c?=
 =?us-ascii?Q?SBYsdN4MLWbTEHmKKQSKcA2qyet1O/QSrer+1TgXJvqvDjV4h2EWMOqjk3KI?=
 =?us-ascii?Q?j/zoTA2q8mfQkGlcIhgiI2lhrQD1f9Nltbn2YQrNimH3drcu/pxHj3HYrwhi?=
 =?us-ascii?Q?zs/pWHWNaiO9v7tzFi5T1ssV4fcG6LvJYKR5gjNzaU9xg3yiuJapH2T8kbMV?=
 =?us-ascii?Q?XCFbyfXRpGbFdd5vJjsx41dLGZuhhblmK6LiFaBlkw1wKnIsZDLKnJMhNYlK?=
 =?us-ascii?Q?jVf/mg+aO8FHKSgqNwMKUTXyLdJ57xEyR0PbwWrZ7x/QGUXAyCAhuT2JfZYY?=
 =?us-ascii?Q?vdpH0BfPMIQY259yYSoa4o8Rwbd7BUjQAp3xSQC103rupEQ/2/a+73NBfa6q?=
 =?us-ascii?Q?g6SllCBbNcuPFPxBbxZg+2WWP3AP0Q1OkmCEaBFM6kvysetYxNdAQPzt7+de?=
 =?us-ascii?Q?v+Kjqt2+RsyDl9icfAxZALNNl1OLJEjN6uQpU9vhqHkkS0HriErw4sBFuMOX?=
 =?us-ascii?Q?wV/cBZqy4xiX/vcNl33HowK+SqLvINcvqarfKx/xgTVTxxnd/xLAE/Pz71hA?=
 =?us-ascii?Q?S6jym79Gw7iuv98oaCBi1wxbuzl5l0l8HKm2EgZvgpN+nXs4wXa6lrqr0Mqu?=
 =?us-ascii?Q?Kl3os6i2fMaVCg27769Z2rGi//T/FjChR5Uw0mn8TZYUx2mDbpW0CckgQDLV?=
 =?us-ascii?Q?s69Gazo2ayGwpkbyh5KxXe5bXG0iToP9oWjwMFfpgvIyOljna+ULD9Zbo+sr?=
 =?us-ascii?Q?hWGUITkBmYwxfBlg0uoTr3nmBuVuROo91LhS6H7Dentl85/dTqWUNNPnoRwz?=
 =?us-ascii?Q?ch3kztU/qWkoJ4Di1htpG4Or05JskrS48VaWUKHz5/djh72I8cdxVpVybFRO?=
 =?us-ascii?Q?22621vY6Pg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ed06358-28f0-494e-26f0-08df54f8ad5e
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:58:34.6566
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sC7oEf3DdwTZpksR1m8z0qo7CGt9DNCbeFZlk3HHs+i8Wja85JW+nq2ewSFDyfy0q2KzBPCrqSxbuUxCdMoekb3UoTEXrbfbkTYqgQktsC0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1136

> On 26.12.06 10:31, Zhiqi Zhang wrote:
> Each JH7100 pin group is documented as using either "pins" or "pinmux",
> but the schema only described that rule in prose.
>=20
> Encode the rule with oneOf so binding validation rejects groups that prov=
ide
> both properties or neither property.
>=20
> Fixes: 7431b391df95 ("dt-bindings: pinctrl: Add StarFive JH7100 bindings"=
)
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> ---
>  .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git
> a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
> b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
> index 3f14eab01c..f70e2e5fbd 100644
> --- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.y=
aml
> +++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.
> +++ yaml
> @@ -154,6 +154,12 @@ patternProperties:
>              description: enable strong pull-up.
>              type: boolean
>=20
> +        oneOf:
> +          - required:
> +              - pins
> +          - required:
> +              - pinmux
> +
>          additionalProperties: false
>=20
>      additionalProperties: false
> --
> 2.54.0 (Apple Git-157)

Acked-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal
