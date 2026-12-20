Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809430;
	b=XkbjKTS7dz32b3/84Kw5uNeFPkHA7sgTqRrwvaHeCA2eC8JFAYigdv2bRmhT406Nt8Ae
	 eDmrUPEbR9wtxPPK175PWDuaVZFNHqwHxSO3/6D+7zhEsK3t9al2/2UagzI3Fwv+Lrt+5
	 A/3cDizbzE6LEhIHkLRWVMFc6MYkQyFt7wgbbWu+Sw/cSS7u0nvQciUHOWtEbYt/4gijE
	 LS+7HRa23MGVhandXs/UFm20+3d8qEmoTB3wQKSVDYUf1q9M0nmc046ufpUv9YFoBeRDX
	 +0jz916V6SdAivRcO+hE14rSfAN4dTMftveGUdEEsNJILqR2tGPRmQkP3ziu4utJK2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809430;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=sZjzt9atBaRGdn8kBbD36Q/WREixvVvUXj792HjUm03Xb2zlvtgtLyl3iHsYcL0fh35O
	 xH07s5uDHSr5blRtek77AD5GiB6jqJnMTLGEICPFCUUU+3JKk7gVdVhjz5jbCbpfbIygG
	 aheoK+UM9KEHJEiFGQU8H6bnG5Zu1Ig5T/PpLczPk4r67fdwuTiZQcu6tjTgQ1oeICJ0h
	 LRI5NJyHzQl/B4MhZJgbMIu0tmEhsgyGYIOOYZzWHRLek6ohySDwWkDJDjCjtWbwnLX0o
	 2mP1y6hHWe67+vv62pYqAWO9r6fPOzXICjYKFRbdtRZbXKI7HcLt1QQtnwusaORgpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A952606A338
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 23:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A952606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-1ZH4jHYlOM6vMubaBaptDw-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: 1ZH4jHYlOM6vMubaBaptDw-1
X-Mimecast-MFC-AGG-ID: 1ZH4jHYlOM6vMubaBaptDw_1797809425
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so28775505e9.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797809425; x=1798414225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=iDNZzVhjOFxQCZzEp5Ai+CtmiLDLXzfdIb+IdyCtgCsJoCQIV/3YM8XXGkN+sEQ8iB
         T6I8vZ6EI/6enU8m98VqnZ9Zj+j807Oa28Becjl1lHOBjiLuMayvWh4CkMbAoVhwr3vh
         n0mKrcsjTZvoUW0UuaFQPGnygbCxQLzw1OtqXufG8a8h/e+PBEpm1a42Z80ghA3CzBJw
         /7v9zE3NFM7yK962KHap7wQ9/IgNyVhQkBt6hFCFY/L/jF1AIk8EUkJIrhxfgIDWmqGj
         yzvoBjD5X+Yy401oxfFn3BVELYmuaKEQcT2Uyca13ir0czzgDv2CSkfBQIkbdj/zzgfc
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=pzuYaXgpP3znKnPQ50c46V0LGqBlB5z08LgbFyqFLm2DDoxngMdfomIEi5fomRxTwC
         DJrE5riZTEgIj1DmBTH8qDDMKYiYH6jqauRaUgzlOmaMCenAXmKpJZw1hV4e1GGYOZvm
         SDOJRSwXeqeIo1AbWgW7qbaFbjoS4QAMGkMyA48eYJ3XcUjEJO4b/63XGMD194MGSscu
         rxsPdAbkEvtFLfoCaTTtcpy6KSFazfgqnLAh4LiGw8xMcXra5FydT7t9v6+WOXM2jFDW
         J+bg45/Y7KQ0ftlk5Vv57nYXUZ4TMf4y+w9Gf4oNjFtpLA2BJ4JC81w2TO4QFpO131th
         j/tw==
X-Forwarded-Encrypted: i=1; AL+hErGM0XHM3HSF6zXvlkFiURvWBbx7ZqbKHHIVVTEHyA//D75oQQFvqdzpKjBWlrw0ReCVUKU6eOn2mn56@vger.kernel.org
X-Gm-Message-State: AB4q+uGOFxpf8lPdqlL64cMvuZ0cwo+y/26RxRUdrlUPuchoBSJs31mM
	TOaw6Tls+N2iRIV3RMeMxBuGQKgeQvnRWweVATrJrV3GDvpuotSO9q1vLsZT3FrCxfXCSHeIvZi
	vF3FDWK6JOHxufenmEAuASudPERuoxKSzmRdRBA5bfIigQSiZNnAR42gBFAIufS4=
X-Gm-Gg: AZFdTZdwq95/t92RQwVTaQ2xB9wbPmITRLbKARvxsUBB+NRC3uYFg7SkWxbJAb6KT0x
	CUQNATm8t67ITKP1DehojaEGCbj3DidNki+iW9vsAlxBIdmvwfJIFF4Zogg6rV2e3U9QTfieHia
	1GEranVGnkVIEf45BbYletKrHCYp6JAQnqmFfzC/P/FTRjbcEpGnsiJbvMrQwdlBXQUjUcQHv3b
	ZdxkRQsGDyHRE2wrXih/emW/6MM4WiT1KCBmaR3ZR20KVDcxyBbpt+BfMCDdAO1mjZ1Bt+cNEVg
	LPs1h8PJmAb3GDzPPAn9OAWQViiQc2xF7bG2GVthXNWSNYvpa1Jn5wx86wergMvu06SP4aIISJS
	dv1QtrQoofFFGggrJVZ8pzXwFTBV1Z3BU4YV766915oN0+M69Kmk1IA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281825e9.10.1797809424803;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
