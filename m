Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832868;
	b=QxgOqrZ3hKYFAlgmbg45w+qtuECx+YIiqqLng4sMPbjAtL47/vkJ0df4W+f6QHThpEgV
	 e7bmm/aMUDZ32Ugo4ezNZDsVV2Ijv1JFoQtnePN9kXxRwhUpZlu8x4ONRmxurYoXRwEWC
	 68bLGh5SW0QCQHD51/C/a86TOEbL3FT3wdFIMJBnaKYSvRWvresTYRsowutokvZFPCdpp
	 G/hBMPFJiogodpTCat1WQ7gE9q0SSnGplitEs5YIr7heR3wQXJxbE7J+XrrRj/IerW9Wy
	 T7570EseirnQBTt4M9Nj6wYZZJ+MeJB/r70o5hRk/7Duzg4aCCvJA3FZzWBxvxB8Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
	b=LFcGtksdIaT1wEqZa/uDWBkdhGveNyda6LMmcl1lvK31uALW9uCfiCvsmWQslYYLogzQ
	 dkL6CkukjqdAn01ookkyM/cKU72HRYe3CbXniVCSVtSGeFIJZdl+56XqOUMbrd6VThunb
	 /OBv1aK79ASToYUwI1qmj4UCS7aRZOT/HJzSXmvGh/E+3hhc3DYQWpNP6RSw2oEcHi3Vq
	 vlm9OqYcUCJIFzy8771KTllX/0IEXmvpYeaicyKYgrLfr8DPtSb5qToA2yvgQBGzSwOBk
	 uKsCtAOmQpQymyPJs9U1aQn4cgKjthcW6SikLvNAYbUX12mxXn1UhRNp07ReXqJbGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFDC606A33C
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFDC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso11273365e9.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 08:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832865; x=1797437665; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=KvEy01aoSdk9bGcb2MCO8n0xoKvZ0txc7TJNZUq6aqgcM34geVMfR4EQ11QqNsnJcb
         1fmZ1RjIIakkxXxtAk+j6CbzPBCec9Yw5eV8kZA1nflGOOfZp2aiE1CfLq1ibskUeV+H
         Qx1sl5JyQkp7Di8hO6lc2YRZTszdVzV5z+YWyz/2/4J2prYF5Wtx9DaTEtwU2V3LEzSD
         KMmOLYEdRUcJ60HNqxAuT61UjYn5zQmN+cpS1N6aIAdY0k6DfZZ4r4LJ6Qx4PeErWJxK
         S/mNZzDwOX/8u6+jq0/j10xYXnw2TsacxNMyQIb180HG9OQf7haVSmtBiocsWm9iFfqO
         el0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832865; x=1797437665;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=Usky9Niarxt55qVkL6hYFRqKGyzL/ux/XCxYKmBsyL+gLVi5cq3u+OJIN5pGyn9GnW
         OIE8zOTiNAWoQC7Mh39Ve/oWepl+jbBHQBJsp1vSTk7a+i5qPJPL6tTJcpZ7Dh4GTSqm
         KqJj1PzlDTvIKnF8Y5hLuGXr5Zn75uW/E+sER8dKxSRjta1KWrN1nwwKSCfpEaMvNVJK
         hHcQgCJvw9NSl/8lBuHz7Wx2b2cAxxVgQ4/qDOAIulBiYOMGttwOrShWPRtyHuyj1rKb
         rzEItcjmYwrFBQmxEcZcvozP5sr5om+BDnX+Q0t6/WyzLM06xmZHollCMVMtR2rOeAPf
         ik0w==
X-Forwarded-Encrypted: i=1; AL+hErExSqIeNUoC6PoKqrPmaWAX7tBKEBEDmCtEGHyHsvuyWXStyJRhUrOdYBgaKDei/ZUEJpnYh/PNvkRn@vger.kernel.org
X-Gm-Message-State: APuU4Z+jEemxeFLl80+hrLy+E9e6S9xk0syh27glYJf96s85fID+aTtS
	pnsrRwxbKViWylJvzGQLeKzgEEdnavXSOhCVQz6EELuD0gu2VNrzjrik
X-Gm-Gg: AZFdTZeK2UC8mIINq4GM4Z2FX3SSzo5ZgEUL8H9llFKcRRUV4/o0e0em4koM5rhUfQN
	L4wGY12uQHyscN0tYYi9qAWZjnx4/UQsvxEDbz9IpIcxGBpFwBdyHPw5NdqdcxSzep4eeoDKTfJ
	aQGSppqtgOe1K28KafPZp2tid8f13BJmJ/1mEhJLn2SAYE36fXj5IMWz7I98wi8Nu+JfA59y3qw
	TlbPbqKSFoNImpfZUq5zAMt8UbDnZoVLd3fabtfEHYz7RlNaapCB5QQi/W5rLaOBA4N0FosErnh
	/8TDNrZ07DMnN5GYx52usOC/nH8i2HHVco2TZhXOPQ8FlrDoJAP+yxcnpNkrT/KxomvjvTHVAmP
	Pqey8h61Khc2FWsU3lbSlHNCe/+CcJrGOUncUFHxo/d5A2cTAEw0C9rnPVQ8J3+N/bOCYLQkRWv
	o5EJhoziEd2oCFQ4pDxxXI+jqaM8MZSHSJw95FtI2pGD5NGh8hmnSKdbgaobl8oTGKNpXDyydjz
	DAzMgG9uBUzFc6uIXTog9S0Ulxbfx1UA47znxw7a8Jg4/jRFgWqUb/QRMpCJkDZY6EaQL9Sk7NT
	FJW7BdI3N4RH3oqDen0pj+PimPrlkFHcrbx9v6mQ1HFhnZC36NUEp/8DcOSxvFfvZ6uZ1MSxqoK
	oBiZg75imMXP4ZyoYJxtEMaoc+najZfzNnMtRoSXI/dsZInKd
X-Received: by 2002:a05:600c:6388:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc0ed27e1cmr63348365e9.11.1796832865386;
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm48309235e9.8.2026.12.09.08.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Date: Wed, 9 Dec 2026 17:14:24 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
 <sashiko-outbox-258526@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258526@kernel.org>

On Wed, Dec 09, 2026 at 10:38:46AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] of: property: parse_map_prop() NULL return aborts
>   of_link_property() early
> --
> 
> commit 62c2a68c52f4746073c3461094b098c6741b3a49
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> of: property: fw_devlink: Follow GPIO nexus maps
> 
> This commit switches fw_devlink GPIO property parsing to
> of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
> the actual mapped GPIO providers.
> 
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> 
> > diff --git a/drivers/of/property.c b/drivers/of/property.c
> > index 51db25cbcd4e8..3237361704d6d 100644
> > --- a/drivers/of/property.c
> > +++ b/drivers/of/property.c
> > @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
> >  	return sup_args.np;
> >  }
> >  
> > +static struct device_node *parse_map_prop(struct device_node *np,
> > +					  const char *prop_name, int index,
> > +					  const char *stem_name)
> > +{
> > +	struct of_phandle_args sup_args;
> > +
> > +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> > +					   &sup_args))
> > +		return NULL;
> > +
> > +	return sup_args.np;
> > +}
> 
> [Severity: Medium]
> Can returning NULL on any error from of_parse_phandle_with_args_map() abort
> of_link_property() before it links later entries in a multi-entry GPIO
> property?

Yes, for an entry that its map routes to a disabled provider, and also
for one that matches no map entry. The same applies to the PWM and clock
patches (5/8 and 7/8).

>
> of_link_property() stops iterating on the first NULL from s->parse_prop().
> Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
> allowing of_link_to_phandle() to skip it while iteration continued.
> 
> With this change, if an earlier entry maps through gpio-map to a disabled
> provider, of_parse_phandle_with_args_map() rejects it via
> !of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
> that into NULL and terminates the loop early.
> 
> All subsequent valid GPIO suppliers in the same property then never receive
> fw_devlink links, breaking probe and suspend/resume ordering as well as
> sync_state() dependency tracking.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=2

This seems like a real problem, since the of_link_property() kernel-doc
says that a failed attempt to create a link must not result in an
immediate return.

The impact is probably low, though: the consumer itself still probes,
and no in-tree DT uses gpio-map, pwm-map or clock-map yet.

One way to fix it would be for parse_map_prop() to return an error
pointer for an entry that exists but does not resolve, and for
of_link_property() to skip it.

I'm not sure if this is something we should fix now in a v5, or to fix
in a follow-up.

Kind regards,
Ernest
