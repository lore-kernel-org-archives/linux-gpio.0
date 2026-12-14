Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232088;
	b=BYshvEH/EW/hdJ7gYxQSXd6sP2RcemDgohnBRBduP9Wp9hHy5FY6PGhHOJtSXJfjRYzG
	 PjLC8V7GIh7O6NNXXsrMG59hn39FludjkidltrPRL+1sG65iW//ewfAesqQJ7N10HxCag
	 JqZhaaqvi40xnomnsupw9fQ5jcPP6wHUxSoMnqicp6D0PLXzClCn/y20SgZr3I4ZfEOKZ
	 Q4pq7JhXpwkvgFl42XSbT8yV2yuPqO6insqnaXYE0nnRiLzSgVYiw8NKQ4LQ8xpvLLvm5
	 c60QystAMNiW+6uusuVqltVuQQZWzATyAyhJaw9DoZepTqKtNrQfR5x9FpYx2d5JWkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232088;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=seU0Kg95CjnWPdlTmOJwO2rbHA4w9yG02AfZtD41YiM=;
	b=uk0aD8zUleEEDY+Is0sx+eDqffmq3F4RjecEjxd7UV+RoYDyFdVgfUTqQPAeIxIHxNBI
	 LIh5LD8FQ9h26Z896hWYHGZ0eAxOoytHazXvrZWwCqEN73Y+ol9D2Cmcjge94bxhDBs3g
	 Z0+fJmeUMpdzqIwQioQYM81WqFGuvG9t5jILiUqVnwXdtCRCaiifdZcQOw6Q2gn5oxjMj
	 +e+l6y6nSrDLXB1DHW1xcdPsJLn56I9dDAMQSgKTKM6TUlyaIFAWQB3rogKP2cwiqJChg
	 bsqaHnQ/HbZdTwsH6H2/SLwZjrVFGA7C2DKSq+EdF96haAHkZKCJ4nbXIW0pSeaWiCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IMTrOOct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96743606A31D;
	Mon, 14 Dec 2026 07:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IMTrOOct
ARC-Seal: i=1; a=rsa-sha256; t=1797232062; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Ht+7Mm1lo2OLUIBleptjOFbckv7g11UiDOh0ES3DPQ+jVv4WmFLy4bgaV0/Rk/GjKe4zZN4okkn03x/PonJjZ9r3cu2Enbb1VaiIbx6X4Xrn/SbZlIr2f0GcyMQ12WV1psg6ieolepeuLSK8ygiWKrQtlp7VFV4eQpayVmAGZXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232062; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=seU0Kg95CjnWPdlTmOJwO2rbHA4w9yG02AfZtD41YiM=; 
	b=DCp/d2h1Es22nqwCjiKSc8NsAYma+jlHRTmWAC8Qi2LXe0Idwlg8H0AChpcPj/zahp8YCX0W7NvQ8NWEMJzppkdBzOjpZN+gpf9Q8yHaSHzj6alUG4HB1c5ohWd6rEUJ3Jrm9mzUqaYThanu2Zd/cXAPYh7KN6QmBTjLkcpQhlI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=IMTrOOctv5LraQr0OQH77Uk/zRoIpKXGnI8MiPBRITqZg82vZOEsPHqTbkI0ayltphgUj8FwWx5i9bn8DvtoX9MAVqAxMLw2lTGX7vkvWTnwEB0Y/NLsbyH5f7qpLvcmSMrAQt2qWZVuctrJb1QgTdvfQgCz6LxitmPzYYdcPlU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=seU0Kg95CjnWPdlTmOJwO2rbHA4w9yG02AfZtD41YiM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 17972320603822.619993183456131;
	Mon, 14 Dec 2026 12:37:40 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/2] pinctrl: qcom: Add Camano TLMM support
Date: Mon, 14 Dec 2026 07:06:19 +0000
Message-Id: <20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRJkRcRSyqMxihpEUkTe+uW
 L7F/wE8OSYPTRbA0cWeN5sg8wzMpO1IgjEZVKEqqaQURq/abmJnaw63iALrAUvS2CuEFO2OBr6
 /Ydv99mc/kzneC8T4AMdBXkpyAAAA
X-Change-ID: 20261211-camano-pinctrl-0d8fd5eadb2d
To: Bartosz Golaszewski <brgl@kernel.org>, 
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
Aditya Choudhury (2):
      dt-bindings: pinctrl: document the Camano Top Level Mode Multiplexer
      pinctrl: qcom: Add Camano pinctrl driver

 .../bindings/pinctrl/qcom,camano-tlmm.yaml         |  130 ++
 drivers/pinctrl/qcom/Kconfig.msm                   |    9 +
 drivers/pinctrl/qcom/Makefile                      |    1 +
 drivers/pinctrl/qcom/pinctrl-camano.c              | 1461 ++++++++++++++++++++
 4 files changed, 1601 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-camano-pinctrl-0d8fd5eadb2d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

