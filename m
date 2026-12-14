Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236542;
	b=MkVeh8aimkzy+zgs13EILxv7KL4Itcb6eBL0nL2NmN2Au3UM/m7qZcvVeuYgUsubKr02
	 Of1e396Pvp3Ezn9PwD+R5/xob4YwgwQNoUi2myk2lHdcFdNHP/I7GHhJLYJ9w7CLfxYal
	 nKp7RiCQ4j0Pv4lOvsjmfhLuH/raoYPZ+oPp/jB5XJQe3eSIlDTkcihSyX5fienMPycRc
	 NXS1Ale50b4pKvhwLLVpGFdYOnbSvMrWHNFdXOcyu/YEhOTFKWQ+9zB+H7+jOu6n9jahy
	 m5ArPPUbFThharCk7+iQDpiC2ZidwLAOEH2YJ6/fZbkRQcNRBlHCa07l//B2tXMQlgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
	b=pOm8Yk1kElq0bgFgDUuV/BUn1DjUxdpy0HsxRDDLqqCOhgMHEX8G2q6d2RmIubXYbWTd
	 zUmjt+A7QDZiCFN9S7oQlrUVn8nYCp+6Cmln2Q8isvtMUFQG9LduWvTrvzQGGmzfXz5C2
	 bg6hmxC6cvVIbLBBmdokrC82jxR2xgsqixYV8Deolvjt3AmjHrbxmh7kCOlw5tRUBkas+
	 IQ48EGJF+8L0nAaXuvYGXz4ckU7i/cnXDRfJSb/2PHi/eQlYeqTHd8/2+9o4qgAwfW5+G
	 BHBjO8EWmFyeUxsBpjN9QGCj7iujlAmecLEuvaKzAW2uVMILVB9JUOTFNMUDfhbpGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="EbB4ifV/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A966606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A966606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EbB4ifV/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1667907f8f.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 00:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236541; x=1797841341; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=EbB4ifV/MPBLBvcq2es00oj4M6Eor1qfJXQZ90NqXSND/AqrmY0/rvd9ZijWnARENS
         iZmV9sjnWFdiWjEUPd3qfSktePdlQ33dC+NseFpinMgK8V2NF3ijrWRlYC+3WWGi4J5L
         6sqT5/sPZ5KPCXDXMwUZ8mD5b4ZhJw2fIthGbiXp6hUl7EJuh5ieHHSkeRYfR2HfiEbd
         ec2zpDJml3RPmQNGtooh8Io1tqAICWGoEoBuzSPfuoiwiQg96dFWRUB0zL/gchMfjJMD
         FezRmYtvmLmRkeYr3BSbiU3ExHk/DCNj+CSxZ4UfJ6BWZ4ldvkDHDXlXCub5ouFjgODs
         licg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236541; x=1797841341;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=W2LfI4qL1B3BYzhHQbbeP/bXWSirrnYPd97mze7sAboZ4Dlc2O6tpKOAPc3sINn8bb
         hvH3jB8kQ2BfumCwSDTAR64kRkRVQJKXj3gZJjVx01Qb+9miZ/E7bSXghvByqblfYBMV
         AJn1vtoZvXVLn41s7bm8+8AuUqTnIqSbzbZAEDHMSX/EH2jOD7Xycl6KWHUzvtaON5lX
         pEnNy89hJ+ZuutUfrzdrpAJnT9HMFIvYRTrNJBpDH0Ckdajs3eNrxnyl7ZkFy4zfawRL
         MXLE759EU2hzSk5L/SZP6wgb28ASs5QNMyrx5Zr6jRs0VgOB+Rko3/pwzuqJI/MEslUF
         UvHw==
X-Forwarded-Encrypted: i=1; AL+hErH2afRdtBfHMYJr/F+zmr83l2PBK+Twqd5CMyDofkZcUtP502R+Wf4RgwwOxNSUPEd6uYnMycI2v4u4@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ETQZuSwwDqEuA9eH49EqsdsBr2l4M/NfxQjjGnOQ5TchBmnb
	bTfOrbn4ATxYQZ4Lqf/nUz5gCdH+bFYc6ha972CyppBrfVrL5DK33VvYJQZOZ1638Tw=
X-Gm-Gg: AZFdTZfPx/iDVrXXvbKsEs+rvV43crLgP1q5+n41hEssnJ/ZAS5dFpnZZKHYPtjTk1y
	LbebuiENvixFZ63ja40iXmIVTq2LPYeOrtMpDuT/AjHRjRNI02UjlMPpGZ8+4JEouKNlCmc4tEw
	Bxf/ZBn53faHnVJVUQnIC7wpdG4ftYxAcis59m1DPlbOADtg8dBtISpN5I/cKwb10t9WaYzo85A
	X20kTV8Mg+29uDe0GyGqcMQSHx4EjhCqHUy06qIqheykG4sGn2Nf6UIrIRocgUEgqBCDWxomOyY
	w9KuzKE0O4UTTbXOS98PAVONqirLBI90YC0DcVmFJ1KhJPqiv2ZV0B9GeFYKTHgHIAwHxNydDNV
	ZrlhZaAK/MQQUZpZRvoyhS/x8G4CB0oRShGRsOuQ7rYdDXG4bLq0Efm0HT45YkxTe8HHIuKomd+
	qVAo6+rILtstz5RojMm7z3ZPFpsoxthREdSbygq5NqF7VG/1QzA5H4qKI17GOKKY9mIMIuRhBU8
	3nDtYzkg5VgleqWFZsnHtTIvwNBYVAAWSNaXR0RmlRGI6RbCSqmunAKiHJaxwu8PYfkMnqbUO5T
	G+TscZ/6xSmRFbRJKZPp8xpd7pQ3LvQ2F47XxLUaS2gTosoDKWr9MAqG9U4P2YBSXyIEJos14OM
	Cwpb0wY9qx60Mb90dnv9OmZ1U0Sd2HjOHDqcqoQ==
X-Received: by 2002:adf:e19e:0:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e4e57720b7mr10239268f8f.37.1797236540904;
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm7866159f8f.13.2026.12.14.00.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:22:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Message-ID: <ax-m6-23pnLpF2uR@monoceros>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xhb6qjr3svpxziri"
Content-Disposition: inline
In-Reply-To: <20261211171601.2032235-3-angelo.compagnucci@gmail.com>


--xhb6qjr3svpxziri
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 06:16:01PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/platform_device.h>.
<linux/mod_devicetable.h> already gives you of_device_id without pulling
in several more *_device_id, so just drop <linux/mod_devicetable.h>.

Thanks
Uwe

--xhb6qjr3svpxziri
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpzcACgkQj4D7WH0S
/k4rDwgAsGCOJJQS63ue84OnPqLqwmgjowKKsWCdMYx2iRQ50UGjVDFVyv0L97yU
rQdlhHLufYIX4tfuKvLcI71EPRqPQA05PtgSJaIrCoqAhOUzGYjvTCDWzWYw0rdN
3AoTgsWT6Ent5df4WeGEa0aMF46ouVFRbFYDi0kxnc8l4xxZ9iqfgZ1BVM9OpnDc
FXIpWU7spbvhmNknGBPyx0zeelABt21wrDza0t4iqyZ0DDMV132oijXYODlbe9b8
yzM0Aw5dJfoiwk8QrekezTxGYdeWovnvb+C0Px0QHhHRoFxRHdaxtBOOAUIk1s3w
wHzCYcikoywI1OQh51Gr1AVvrE0smA==
=0mrq
-----END PGP SIGNATURE-----

--xhb6qjr3svpxziri--
