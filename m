Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818395;
	b=Ob2lgRF5RbM7W0AcXJLyh5ZFeXHHdnINaA6M8pZIrpFsPI5liHo/AT9o8TPqj5Dl49Sb
	 yHJyrM06WUNzYfDKW8aeS4gNQW7YoStDQRAVwPjlfxxMZdNlQreVd5XjxHzEIe8x1W+ls
	 YYzfiGWtobEvv53paIue9n4fNl9aC5zSmckhsFgh+kbzBF40L9fCVlkZOqJKG8wY/i124
	 sTtIN+xOtyuppaPqq5/El3m8GlXaDytvQwwjsBTkPyIywfUK5G5P3esuyFkN7ZBBxajcE
	 SmumwWAlLnJEU8Dy/K/pdoOfwS+UG0YUC5/JVC9cjdYKOg2NK+A3OkIsbOVVfi1bltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818395;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nbi1FpPE/ybUgdE6eDPb2tRuHyCch+XZQV4e8164dCM=;
	b=HQdVxgYH0LtYxSqwp/FmO6bqXdCXeqbbn94QHdxp/dfAxSCfL09tziojsONNQ1WYnwDV
	 NH92ZLRQRh7TtBE2cSCEG5HMNRixLs9G8ZV6BXXmzL0koq0jerfBB4GEGnkRvwTF4jJM2
	 VkUo/G7T/ONQAENwdzLCz9FIP5x+OZOr1R9j80JBzpNMBQmX4Nq2GMOfjB0zUqROYPQlo
	 50qpVl+Vsv4Sh8Ma4pOaD2yCe3cUXlxs4a/NjNi4xBlEclpuVMpQpnaznQ8m/89cnosrN
	 TELaXnxTu9YadPhz1/PKhR4BgVx/7RxI4O44Gasl01ISOp7KdAFLgUi3oTnZWhdOyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIe4zOJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA856606A33E
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIe4zOJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18ACC1F00AEA
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818395;
	bh=Nbi1FpPE/ybUgdE6eDPb2tRuHyCch+XZQV4e8164dCM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cIe4zOJzmugzLza08sBpz6Qv85ejWPKHnV974KQOq7AWNSRdPcGpqRo7iCDLhEtWF
	 Ie5JVbZ2k+7MaqJ2ZKlzH+i4vbj7cvd/pENcuB3RRoNbeytREANCMqK3huAXvIKQpB
	 mBfyIrXL7ubZMMYcFo/lArXSrKdA2C1uI7ZdiJay6kEm0GenxhF/f+75+/f8dmKYeD
	 i5TMf+/gy6f9CWxA16ZsWq4oiJ4ugQpvdCrusUcWb6T+WrTvCT8bUKEqqU+i9/1LV8
	 /Uc4CjcSk6ZkvyQQyuOzHz1leYLb2z7515U3lwWj83lFH3Kp8I728c1sR1F9wcNbbR
	 LSkEkr9/EM1Uw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9524f0aecfdso166257485a.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 17:59:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzVTeXfQxhfnTqPUHq5n80GpffTmwsJ98wQSdKohenR97BrHeNSYKy/c1gNbZnD11waLyfhbH4BdjC@vger.kernel.org
X-Gm-Message-State: AB4q+uFVNG4w2ekJrlGEH5OVGpqxQ89rbUV+hnj0uSX8Hu/w88FCf2Uj
	VYJiIHddo1ZiWBh4hxULCaa0LsWbmBCx1r9HYyHWV3lgFxzDUVWlW2qmvnbosasV6FBODggzqGD
	M0AJ3qtLW4+i3DdgfKY4a/5o1HZN0ez0=
X-Received: by 2002:a05:620a:a408:10b0:949:7b15:95c9 with SMTP id
 af79cd13be357-951dd1d6861mr721685085a.39.1797818394419; Sun, 20 Dec 2026
 17:59:54 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220231616.2142382-1-dakr@kernel.org> <20261220231616.2142382-9-dakr@kernel.org>
In-Reply-To: <20261220231616.2142382-9-dakr@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 09:59:42 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
X-Gm-Features: Aa3M54qXDeb29lX1EWWgeJOUVfQ4uqJ9KT5dmbMaUKfDngqo7l8rSDizDne4rec
Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
Subject: Re: [PATCH 08/10] dma-mapping: benchmark: Allow untainted use of driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, 
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com, 
	xiaqinxin@huawei.com, m.szyprowski@samsung.com, robin.murphy@arm.com, 
	u.kleine-koenig@baylibre.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-spi@vger.kernel.org, linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	xen-devel@lists.xenproject.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 7:17=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Commit 65789daa8087 ("dma-mapping: add benchmark support for streaming
> DMA APIs") documents how to use driver_override to bind
> dma_map_benchmark to a specific platform or PCI device. This lets
> userspace benchmark the DMA mapping implementation used by that device.
>
> Neither benchmark driver opted in, so the driver core now rejects
> matches via driver_override for both drivers by default.
>
> Set .support_driver_override for both drivers to restore this binding
> path.
>
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> ---

We rely on driver_override, as this is how the DMA benchmark is
designed to work.

Acked-by: Barry Song <baohua@kernel.org>
