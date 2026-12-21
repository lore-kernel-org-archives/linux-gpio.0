Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811674;
	b=OXttBZKh4jL8fhisy/c27TmkcifyxGWftxoSJuykIxZWxyHfS5L3jLcSjpmkVNWfWvch
	 dLK4szOLGGjZv47VWAAbaLle2R0qSw4xfU0450A8exox42umnpaK38V3cbCE0kEFAgeXQ
	 6MK5FD0yc3s3qLQ0QRA21taOLRAWuXrMgwE70bNYI13mjr8XMCUu4or2BLxh4aOpEPoBW
	 bBNETmSMK4my5zVXr9Ufe0Mi/F0sHdE6ov4yl0ckn2PgOFA1lrBCkqge8BgJvWFphIOXV
	 exXGQhKm+oKZS3OZ9wywA0NeI1CTay4bcaxKVLw3fHP4lZv0vL3s8fvDmshS8/xg0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811674;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=qjphF102NytDx5jw86Ice61KvdEYezKq/qWgobbGWosxWW0qP+Dn2jKv8dOiaMvVxiCF
	 qRKvmxqpCSwRAMq1o8JqnKN9vAZekq4obiPmR3MEBTinF0ERwMJgci0WuTHOHi7nd5RUA
	 JhE0vqiaJ/38qTWYZfrrBWy6ESAAgOlE2wosGA8EBx4PZ2mSEE791fjgpijxZsVYflX2+
	 Ipdgg3MmvBTC9+mYg266dEEEIUtU3Us3W4X2RTkOMwQotXex5uHVRb2LcLWEoDmgxi2K4
	 dMhezvwFCjcxMH3KKiRp+/KdlPoBiS5iMb8QRsmLDatFBaEd/iGb/KTFuq5yW/97yvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478C9606A697
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 00:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478C9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-301-4H1zWLoKOzK4kJYdJygCTg-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: 4H1zWLoKOzK4kJYdJygCTg-1
X-Mimecast-MFC-AGG-ID: 4H1zWLoKOzK4kJYdJygCTg_1797811670
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so4878025e9.3
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797811670; x=1798416470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=GXBIqfLzG7ZNnVolM9yR1ybCjvA7I78iijUl3LWI+/A2dYNIiKhemcWGNLo6sKcmnF
         Ik6jbJsHo+N5jsZlbVJcJnGpUQHSmY0FXhbRR96d65iBYDTi3UUJOUmqhaKtJKhhxMFY
         EngqV6fEcPrvuZ51rt9QJhlYvxZKMJWlymwtK8YlQALRLRoE+V6N94Ik9UsG9LBCwMRr
         abUO4XZ3KdKfC+DLDXttbyLUTqWPGICfrdvNwHc16UsD9JMAG170idHEWpkTpVDjUgI5
         qB3ExP2xT1lMiFaBEqEm8yvaYHQgVUYLkYzDb6sT6uNRm1nm5SM4StxI9HADwXzaJBQ/
         9uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=dmdIuxHr9gajlwHC4aTlsG4hN7wdGveDlGesnkfKy8cR5ifEBFfYiIV6+PrSJAGttT
         cS3qkCpVF5kjihkVaYQeWin/jPA2C89+kcTw0FkzaXomymIs6x4mzNCw+wK4Vk3SeQAJ
         8IyZqXrwsDYINEZev/qKOdZ7xOXyzZG1w1G9pcNwyNZx6rfTNS+lGshdr0migzJUv2Ks
         9Joph+e1WRGSbPS9dTWlCwbvtMaQZ+YqfStO1Ok6qxl1BWh+m+UBSM4widRcGrqlCXXD
         C1M/ozKp3rSJIpx2uN0kQ3ZTHxOYQmHzlieKQ3DUf0PLu8stmnDlm2sNrqqStj0xaIOI
         uu3A==
X-Forwarded-Encrypted: i=1; AL+hErENixn+oLZxn322xMBpw1RLuL/BRM+J12dY7FKfhDpu6kO5FcN7zamU/OKRtIVKfIdKmaS6UwMzKgYk@vger.kernel.org
X-Gm-Message-State: AB4q+uGST495VX5ngaWZHlTLOADBvOxAEOsrIDl9zziFM2Et2AqXjUwd
	4C4HRWY2Ft6klFI1kwuKZucJG+fWOJ92kccQuCkVbUJ5ypyrrSW1T9LS+NzpzKksSGEFrKHyAsv
	SirDLig3J/B9wW9bBzyonmwQSRem9aZxRPikunhQsFp3kQu9RZRAtIVinWFPxa84=
X-Gm-Gg: AZFdTZcYq9UW+lRp0PJ2R3LoIEPbtGQBxK4jjufFT5s/6+hvnA5IScOfp0Cd7QQoT8u
	7uehMuc7jIXxZmpNGFP7K9FvG80Py+WbVOwk9rmnXLW9sJxubtfW12cM/fYRi4U4AFaKgi77TBk
	lfQrVcZFkfP3KCXnzR9j6xCRQHWYMigmZvJ8YkXTbG1mAXV7JSaT+X3WAh0eGdKI2sYG2lN73E4
	gkyEDv+jF955RZ27LJgCg1x+d+rdhIa0CcA3d+95Q9U/EyID54N1f773bEPC2pV9k2fUESKFnHV
	7PnFn4FoxMuY3gejyTbaZch2nNEku4ptxJcrvGt8jxha8aDgp1/HC+Px8cV2gXiNFNDwvu6c2xz
	lK1I/nOknq/s917PkrB+/3G0zql8HWWuYHEYG2IgEw8+knzUph4GuYg==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662245e9.6.1797811670208;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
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
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

