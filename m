Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580014;
	b=pDWM2W3y4ONBo3OF9WxTI6NLs/miW5Bnft+RS55fbZxyGNDIEhLq4WPVQOTeF2j67jJw
	 kr/34vAtfkEH0yAYjlLXq1lQ06WvIH+B03wDN66bQ6YxO0VORn0GULARQp1JGHeyNCy0w
	 4uKYfSB3yg8aLrLr/7rDTcTZRkbURCKVwXLAADDmqsmLs1oaVH+eyXULMOc+pUt1xCBrk
	 bneuUYOzZrDw26AsKnoQnOEm4dWtsTdPsvSRofSQEqTyRvczSAyC8UZfnEpX/eLCpGXV4
	 M9PEa42uXzpDf7OkEEkzLjxpKijsVHBAUKy69E8G9ONyVqUZbd/fsqq8AjagMnUr1wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580014;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Jz/nKg3tR7gCD8svjbvHkoIT+vsRIAswELSAKlniui0=;
	b=U8xwRa9FcRUc9GZqcinD2WWJU6s3p9qHW1XKJu4H/w2OswKgUOkPlmMo2K7IZDFAoaDo
	 a3LNTg857ef1ERUHIxKgFNLHT6NpOEnZCV+T53aY10JlpGt0geSBpXTJ6CyJJw1onbyXw
	 KBvXsAI/3d1SDbufoaxz+I1Tyu0umag/R8nyxqhH9ER9f6sKurE7eWlp9Va2NIG5zX0D4
	 KiewixAPvwXcdltBl39PgmlaC+yXZgrvO+zVwlo6KERUC/EUtmkJ6jUe4m3RZ/bQ4q1O8
	 Xw5hQaenTouOmYy9yQcImf9EsDR0M7dDZfDqYyanbSpQpIZnr2WcUon2s2UQdXhy2Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="gB4f+/+o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392C6606A33C;
	Fri, 18 Dec 2026 07:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392C6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gB4f+/+o
ARC-Seal: i=1; a=rsa-sha256; t=1797579999; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=RveOXQUi2hk1Rhu2wLHzKQrCiKQ+KqyvYXdOAj/S7Ja9O3aJ0YuWlRCMp2BHks/59syVvDrqx358BspWEDY8tRr91ZrmXsaAsCIwGhg3J3Bm4RSP0rI2v7yXMsPpIvpvBur7vibaS93f8YODnSG9VGxpydE5/+aToEP6t6b1ep4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797579999; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Jz/nKg3tR7gCD8svjbvHkoIT+vsRIAswELSAKlniui0=; 
	b=Xkbb0M9oNWE3WqVy66F5azntAuSOWGFkED/c43Ucs2m8EJeLf2sk9R7fd4GH5pH/tglMsYGYxS8/vCks2X9N6Nf+V+wtmpPmuVhJFlTeHIJoLTC3s1MnutUh5T8tI8lpLGB6iBrPSVSldhLIVz3mIXF5Y1qHYnZethiTBkZYBQY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=gB4f+/+oVibpSjR8LtElcLu9xZhcVDbgrkE/skp2m//CHACFTMKviHIspALVnNermKNNVDAh3uS4K6FvtEVNYGzm+fp+cC1GbX2dv51JRNost6aBNpmCmb49Jk/EbdOvRKwjlzxAGsbjJXFyyzN1K/KKIbeSOcCfV6O81uZNleI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Jz/nKg3tR7gCD8svjbvHkoIT+vsRIAswELSAKlniui0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797579997577151.96947423259155;
	Fri, 18 Dec 2026 13:16:37 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v3 0/2] pinctrl: qcom: Add Camano TLMM support
Date: Fri, 18 Dec 2026 07:46:29 +0000
Message-Id: <20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NzQrCMBAE4FeRnI0kG5uKJ99DPORnY1c0LUktS
 um721S8KHgcmPlmZBkTYWb71cgSDpSpjXNQ6xVzjYln5OTnzECAliAld+ZmYss7iq5PVy78Lvg
 Kjbfg2TzqEgZ6LODx9M75bi/o+qKURkO5b9NzeRxk6X3w7Tc+SC54qJUDoW1dVepAMWCKrQAlN
 hRZeRjgvwGzYa2rAVBLo+2PMU3TC/BsyJsHAQAA
X-Change-ID: 20261211-camano-pinctrl-0d8fd5eadb2d
To: Konrad Dybcio <konradybcio@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the Top Level Mode Multiplexer binding and pinctrl driver for the
Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v3:
- Rename the uim1_*_mir_a/b functions to uim1_*_mira/b, matching the
  other mirror suffixes (Sashiko)
- Konrad, I dropped your Reviewed-by from the driver because of the
  rename, please take another look
- Link to v2: https://patch.msgid.link/20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in

Changes in v2:
- Add the gp_mn, gp_pdm_mira, gp_pdm_mirb, grfc and rffe functions
  (Konrad)
- Link to v1: https://patch.msgid.link/20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in

---
Aditya Choudhury (2):
      dt-bindings: pinctrl: document the Camano Top Level Mode Multiplexer
      pinctrl: qcom: Add Camano pinctrl driver

 .../bindings/pinctrl/qcom,camano-tlmm.yaml         |  131 ++
 drivers/pinctrl/qcom/Kconfig.msm                   |    9 +
 drivers/pinctrl/qcom/Makefile                      |    1 +
 drivers/pinctrl/qcom/pinctrl-camano.c              | 1495 ++++++++++++++++++++
 4 files changed, 1636 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-camano-pinctrl-0d8fd5eadb2d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

