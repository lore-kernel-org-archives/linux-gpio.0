Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354610;
	b=5iv7h45GbsGDw9i8pMeQDFTeJLfmFk2wrdUbaaN6/+l0QkjaWrj9OA/KsLoMoRNCg+2C
	 GiXN5YxjnOtv6UsA2Nfb2meSPubefSfxLzzeKlDfEcBL+xLag5VlvLXGcyuym8im3YqfO
	 gbKlsV/TuTVoyq6OGMiOv0lP0WuA3sQM27LT4fBfrQJCzms++3fJpQY8vdnhMQlHZKDuj
	 gt38wFeSXpSpmGhJU6kjqhFRXr4V3vb9jYrBLFsxVrJzTzWAxqzG+58kMXx+bXVR1ZGs0
	 HbPxrR/5+CskzpbdsDU/VIR5yDUOHf5eKWnT6Tvp8oDufgPwzAPrXF/OSQyDSJrjSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WlrQTRjigag9JxaHPeA+NfObzFCX7BMQRIcbmrSKSQ8=;
	b=A5owl8nF0B9opyXLs+2AglwG42vo4N1qvkq6HboRqO8k5nsGy3hVJt/B2E3VDkfBnSse
	 iifouJCB03aXVyjxIZh8MMQUHuVBgHuKN4KCJipndEwdq79p4wAxCGWZ5iS8yGRmfPYWi
	 U97c7XNNlw13O+NAUMEjEiXV0LS4KUp+QYM9N9CoKroW+gzArvzun4ESgrEnvy/FFVuye
	 D/VMii9toewMC4Djye3SMq/LeT1d7mdCxeW3hUmQLoLgthnGRueA6nUvgCnbbWp6MOitg
	 FJHyTJe4JMxjKo4vX5FhO3iG/nsVUANIJmy0r24TPQPg8GpgJm7iQ+WdwhfIp8NJ6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvL7FsGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A1D606A322;
	Fri,  4 Dec 2026 03:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvL7FsGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A421F000C2;
	Fri,  4 Dec 2026 03:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354610;
	bh=WlrQTRjigag9JxaHPeA+NfObzFCX7BMQRIcbmrSKSQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DvL7FsGPUXMkK8UKmvKptcrLdNtDCP0c7QsekvmxYPcajxSLP22r4uRMNe6gx77Os
	 xs3cDIXzByXHHdeXcGFuWrc+muZu6hBdKjBZOsi6bXhfZVUh4RWDzAW0iMQbobdWd2
	 hI+kKC+TZrirVPdS6YwqUkaIJrDVolFDwkp/XKbU=
Date: Thu, 3 Dec 2026 18:51:43 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rob Herring <robh@kernel.org>
Cc: Josua Mayer <josua@solid-run.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Benjamin Bara <benjamin.bara@skidata.com>,
	Linus Walleij <linusw@kernel.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Jon Nettleton <jon@solid-run.com>,
	Mikhail Anikin <mikhail.anikin@solid-run.com>,
	Yazan Shhady <yazan.shhady@solid-run.com>,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v10 03/11] dt-bindings: usb: cypress,hx3: make peer-hub
 property optional
Message-ID: <2026120339-capillary-undergrad-5959@gregkh>
References: <20260928-rzg2-sr-boards-v10-0-91752ea39cbc@solid-run.com>
 <20260928-rzg2-sr-boards-v10-3-91752ea39cbc@solid-run.com>
 <20261102191628.GA834063-robh@kernel.org>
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
In-Reply-To: <20261102191628.GA834063-robh@kernel.org>

On Mon, Nov 02, 2026 at 01:16:28PM -0600, Rob Herring wrote:
> On Mon, Sep 28, 2026 at 07:33:54PM +0200, Josua Mayer wrote:
> > Cypress HX3 Hubs are combined USB-2.0 and USB-3.0 devices, and should be
> > described by one node per speed and linked by peer-hub property.
> > 
> > It is however possible to install this Hub to a USB-2.0-only host, in
> > which case the USB-3.0 peer has no place in device-tree.
> > 
> > Remove peer-hub from required properties.
> > 
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Josua Mayer <josua@solid-run.com>
> > ---
> >  Documentation/devicetree/bindings/usb/cypress,hx3.yaml | 1 -
> >  1 file changed, 1 deletion(-)
> 
> Applied for 7.4-rc as the .dts change has already been applied, and 
> Greg seems a bit behind.

thanks!
