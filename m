Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=cprv9Cti8UOyzXVaCWf+vuNuODpWHSF+W66OkKVijXdG9d0tkXhZ9ySaBduuybC3WKOV
	 q9xzwAqyLtY8p3+GKSRpxzGsM3ctz8CrWkw/X/cB5XZmcW2L7tFze5Mv2Noty6mRjuPNI
	 LXO1BIK09F3PiD1z/OrmopI5Hk7xApxvgNcBYPX+LY8NF16wKj0kKxozUtFV1BCL3Vqjz
	 g2zmzp1k61Lgz3FDjHCgq0aE3/J2p6NTg8J3YFebBoAjCLylIybOVGYhTMXAH7ZUMQync
	 BPKHL6NfpQn5pOQYUpPTG/Lk3I/YGQzLXosO1BomVHCt2DPMqFanLqnKsGTUaFeJOdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=Y0Cro4BT0OLs6oaCYh90GTJ00ljWxNzhIr/CLafV2iPB9xLcETay3cdTh4NnMBZeVRQ/
	 tA/l3Ph2LOolFY8kvyrNWvm0VzcG3sTNSVlikpKeVXPjGkt280iDoSRzBzqfMwnwpfnUm
	 AZkHCbDRoN9bSrPz+Q2JenhqWm6rpiJTFyjZ3PHycYwXwyya5kwdjze/nnsDO1bnN0P/i
	 fsrzpgYyz4o4mZ0vlro75u558LKBZ52cVGgn+tlFr/R1v9+O0hluDtibQ+ZYpouTMp4i3
	 bAxhuVxrENOY974lnEf5weIbYntmvRiqGrT2iMfHSsTUne5e1o6HpNvMSemzXwxC7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F881606A32A
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F881606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so40131345e9.2
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=iv0fnDO6nWqlzxf2nJT72xJ8AENP99dVNVb7kDZO4CzcF8SgUXEKO9IgfH0U98BeJE
         Lq2Gy4eQ0GTHF2T+Ih2sPRUlKniES6i4QzeXeca3P3v5hgSpXc/6pk1nEF+iDzfo2WPX
         hl0jBalN75q6WeVWG+G7ViDOj69v6tEQVYgR7csMnNYQFWG9MwqNrmmPSCxsYsvxrVVm
         NyVSHHGbJG/KxccMdiQ/EXIsBEQhcvMvRR3XEXRYxgT7eZerYbi1++h/yAja992llljV
         /o0+qm6NLwJbYsyLaKLEO8Vw+X2Z6OScfezx4RbA/6yJgRRZB6lqZvGhfbYPkEf3oROP
         BXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=mwjh6Eoa+cu9cjDkXPLQbiKFQWvpIeVfpQ8clGtORkL/3HxY6ui8EjOSz7AXxrbbm5
         VqirjKHwg3tnNlYDTDOE52fEQ1IQgxx11vgHi0Tw7/VGHiNq1f3I2GaEV3OQaR2T8O9C
         DPld0o2XhJLmXVkPDb97owviGC1RkdZCz6RmVfgcnigAqDOJXdBj0eQCj0D9hHzcqstf
         6Wrp58rdqTt8wGoB2Xuo0ysUXJU7LVVYFEzBHaYevLqcd/Re0Jj6/r70ZUH3Y4ipqRqx
         jEEr5Y3zRzuB/A384fog2IqfUc5mYaEoCWocfASONVWcYjh6FMtDPUNAN24iCj272KQC
         rRCw==
X-Forwarded-Encrypted: i=1; AL+hErE0X6xMcqQsmiWxTi2nXjlHT8sifTQTJ5+0/WKhfF1LkIPMkHqn0/nlQkNrmctL+KbxkAFGVeOrw/tv@vger.kernel.org
X-Gm-Message-State: AB4q+uFwL0TknbaWgimXMhLh9dnSxHhGbxOre0WP0WyZh7pS+iPVk9Q8
	0fA8WylvhawcgHnInmPZcjrdU7MFm93V5DhKx/tNYiZrUptEr3UUw37CUkZuUUolDcc=
X-Gm-Gg: AZFdTZevYl4+YfeBUgB4Bq6hCs8eXKkT412ZE4R+vCNBBfQx2JJWyWD/BaKLSt74P1/
	SvCZLdfXmEK1RGfVrE5lI51ADi91LeR0HBnSGgomZaPtP56eLA950nIWsflMezbSSrA/ylAyjxO
	fymBA93vWXHOYjHtqlckspbWyAysZs4lhlVRupXfGyBlsp1FJue/qzSIGFggG8d2ZX6f+XWXmqZ
	6jf/FtdjL2+Rn9vsvMn5T71b8rZFqt+LAa8SnHa/srw8/qBVPv/9Yz3gi1NmMH/4ovuZ+F/B0TC
	4wyqI4TxIUMcDX9nIjCICmKYDlmm/n9DewvWEjGl+QRf/SMB2usZy6Na3TeLFUNU+ijWd0EfyRl
	XjqWqi3EmgMcMXF3HMN9Bmknv1Gt1nnl3fYW3z3RN2pbeP88rN0o679NOi49XsLlNvvS7j/dGy2
	Qz5GAnl11T16OYGIAUXaaakc4YZhW/y64Lmfu/JbWalWEVMzpjkL+ZMJk+WidLmYf/B3K3Km1D9
	1d9nPaEE7L2FSG86OBcWEZdAATt9cRRB6Odti95Ujg5rd86yxMETVPA1tBGxV/kiEKgFevUHaFA
	evSPUuHVE+AwAtE62mmKPGWm/3leZJxQfgkNele+4VabgR1B15Qwzb1/
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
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
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
