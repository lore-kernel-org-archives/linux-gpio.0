Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418164;
	b=NrZzG0D9tVd14kwuWfvid2eg9RGb0jDkx4eHfuV7I18L6JsOxMisxtvBFYRBGfYGzK+j
	 1avV2exY1mmWFbnBnu2w9xlq4EL7kx6VP3Dqo8ayNlt0jOr1JbrLCHltAlJ6BdVSVRwIR
	 ngHInxklm83FzZ3efBtUekYa+TGA7y2kn55ga2M2O09oZv2bMTl/oZzKx6zZaIa+aOMla
	 2GqXq3b/BP/JM1RpH12r1nwowhdATY+XR+UMVXjNHALV5U3p0xRwXa/TSZ4Hqn2/JB4Wd
	 vgGCS2EQDZyupcuLdB0arjqw7ued1Nz8C7lfNTP2Mgk4F5m8BKWfF9vDR994W5orw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
	b=W5cTeJPW1KPTSRF/MaB+5q4FNm2hnKaBC/vlRK65v5YFwCsFrPF7XEPcTdgV1U8NiE6B
	 hamENnnA0O7QTPT1Sgkz1z2PQdTG2GD38TjQMgdR6/oXt1fQ2nQtAJ7thTgQtlgnLLSVO
	 I73ZwDQX8WlI+7rmjAry08KrA92qnzpfwjSImnI94fNB0q4lgqcEedQJrg/c8Ua23PcoX
	 wA2MdH9k2cvYJUjg4+OSlqHcT36frTLA9bRRhY1+BYvB0UE59j7K4zVsezmVSDLslV+K/
	 6vrYhzNMcDvkQHMEEw5MBJO8+RYPICZSl/dmsWD1oiKk+gWyhr7oRVsz6Vw/nFLBD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4F8606A330
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 21:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1214403f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 13:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418162; x=1797022962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=NxOFgkK+NEOBbUIwZLPxU8PzOxttAjsSJFay5B2Xt9YxOC6Sr1monwLEXn0yPhTMfC
         cl1CZGSotgszUjWj4qDk9SdGfRrY5CD/vOTFvFPgqvq2kdCehY4t+5Vuvwz9aFAfY+w7
         qPTGTOIWgkRMWGV6QtjePfJXzZtThOMAirR/T7F/c7uWy/Huv5J2yc8JT7yox6B5EXYu
         xI3AyRBFgifzelZnJFFZmkLiCJxC3LFz/fGjV4xRak0X9VZY6ws+UMibPCBx5p8qSyKH
         fiQHzoXo1DUNv3THfmJb2CdYofFCaD6VHo/VtmTPZ6UHHkU69jtdxy1+7Efi9NMPU+hK
         dgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418162; x=1797022962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=ZIObvaRkguzNSnp67hpNy1HnZ2KQlIw1imIIVLElr9pB7cntyWU4XXleJJhp80hyxI
         A4+IcKhE/eUsxgrkbyW6Yt8EelVD64WVWysXzCbbws81DQFlWBizB9INUQcnSUSFfOPR
         CJCQrEOX0NYxiAkeZyFM++IsIcZC6+HRceja9xtO+BvehD0FkJT251dC0oZ+ZfIRAGLo
         usw1+qZ+VCPEp+uoUD69RlLgwqkoDZp5kh/S8Sf1/EKa5bCsK6UEc/xmMDSSJR0LHtHd
         h5TpXi8xQGBLbmpo+P0oEZPSfwJlUaCm4X8zv+sHAY3p0d8XVYmWUbjBSRc1zUPQFvw8
         l+/w==
X-Forwarded-Encrypted: i=1; AL+hErGmszj3qxfQWZQKW9RamJatsodiI9WsFPMggiatj0bsitZrpW5y5bQLHT+CFKciJ2TWN5/TEI2wXxOQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEGjZFgHDbman9Umh9u+FBx5vt9Cmoo3Dldkje49MYUTxgOn+4t
	BHPPxyTHPjpKZR2oP2tkxTLkrbrNYtqHEO07HmP3X/qJWf7IJ9tsmmw7
X-Gm-Gg: AZFdTZdf077+8VD4s2X1i22JUy14HrpRz9Fhd9HnEL6sm4GHJRcaMFoi8+APEfNMHJE
	cyRNNBv6Cf8hsbTR+r1WjGgsgHt4nnphkg/DxjeW1qdMHGVizbcFXaDzOXhZFe8erZYG6K3+4HJ
	Jl4spSocDAHTe3FDTeKu8ng15t3KMVj68nCAUj2+ooJ9f8ZjMtC+on8TPjIrbWm6MpbaJAg9m5l
	WmfoP0g/uqm3V0m+MgcCWoHSID/pthqtAkFVkr1lB4MYeJexNYlqE9S9Kw+6gXkMAFG8XJTVcpf
	6qUZwwqrZgKtwwCld17B2mjgcTJDVuycUGMz2942Rg/s9XstIAq6WuB1rUk1zQrOZiSr3jvZRnY
	RvTEfV1ns4vGdMkl6s7/eUMgyCafn9n8DWiplHQCY28BYW2o7tf0iXFchjsEBEYKNOiB27HF/ee
	Sr/tBJ7EG1VkFCl6KrWFxPRddo05W92Mjh9SUEHnJguuaWdu5ZTb+LJiyStrphrhpLGljhYJ51Q
	eQrB+k755kfp9AnGGDTofsIO9os3Qz5pUcxrVlnYl62fcquEnC80O9S9JjObaSSuivbg2G2ANk2
	2yGAueVKJW8TQdGNpqpoaHbio+Mt
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr6412927f8f.24.1796418161963;
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm7225027f8f.0.2026.12.04.13.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Fri,  4 Dec 2026 23:02:31 +0200
Message-ID: <20261204210233.11284-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
References: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

On Tue, Dec 01, 2026 at 10:12:25PM +0100, Linus Walleij wrote:
> > Documentation/driver-api/pin-control.rst describes no such interface.
>
> I mean literally what I say, that you should implement it,
> as opt-in, per-driver, in the pin control core. I could help, of
> course.

Thanks. I'll look into this as part of the MFD rework after this series
is merged. Your help will be very welcome then.

> > - Patch 3 adds the gpiochip without the four files. The gpiochip uses
> >   the pin functions that the chip reports at probe.
>
> Fair enough.
>
> > - The four files move to a separate patch at the end of the series,
> >   with an entry in Documentation/ABI/testing/. No other patch
> >   depends on it.
>
> I would NACK that patch, so I recommend not sending it.

Understood. v5 will not include that patch. Patch 3 adds the gpiochip
without the four files.

> You are advising the HID maintainers to merge a custom pin
> control ABI that the pin control maintainer is opposed to?

No, that was not my intention. Sorry if my wording gave that impression.

Thanks,
Michael
