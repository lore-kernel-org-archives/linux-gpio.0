Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595301;
	b=DoaafAV2l4QefUpurtmNQUBV+yrK2YK23VzA56919R2NwQaFub7aujzAHg0JemMdPwrY
	 rQvP2yftx2yC4V/5d/p1p+Akf32JcblQ5oW2uRseRlZOuWwuX0zehiFfRd5PT56ZdRcXX
	 FDU7zrmGbyxHHiNHvYQmK4HLob/HUxtBgTG6HynYygj8ozqtdjGyttecIVHZPNpxEpwAn
	 S27Z/jhDFIAqIDKFeNfaeXwtlrD5fgdSmnysnAlCeUwXc21ERdeA2y5FXYAJFHCaxlNNA
	 AaN5PjjCtzyS8LcwpcrLdStZCVV/IJQGGAs+GyktYEs3OOromcHOh+n4vqTkdQnBtvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595301;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=4/wm+xzpqhntakrM10SAaEIPvyPYURJ9k5+h9D4NemI=;
	b=toefksu/pQAjYK4/kI+/RXS/1X5KEjAnNp02qiyL+ZRQlgglrQhX1RRh6oapK8xmy3K0
	 qeLsmJBgcGAMA8cVe+teB8oKc9bxpcmUklTEUFZcDUV2htwqqVDi3SIIPpgjKtKTthef8
	 eHVXu6YEZx88n/wKQwex0VFg+eKPvldy9V1K6bd2bMwy34gpSOgZ95342sQctAphy7wl9
	 ukjctv3OF51As7CqnU2nXqMFmALRFza57X0nm8ynh3pRwYa3iZnTsX2OGHc6tWkAFu8az
	 HunXYlDH1lX9SUFsM5LdXX7a0b6f73PM2OGDF8GT+nsYfyeXUFn4d97Xr4x2laXOeJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UlpSpkwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B026606A32E;
	Fri, 18 Dec 2026 12:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B026606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UlpSpkwA
ARC-Seal: i=1; a=rsa-sha256; t=1797595286; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=XRnxpLBg+NDwAZoNeJ1OrDOpdqIx6J5I+y2zMked9eYEyO7ljcIcHA3d4KWJ0zDpAt/7045o9ngbd40zu9NHyPPNGyolXaXVyB/kUUTm91eoYmElq5Vi5CWuUem1bT5gEziNKKkVM3g0moMZ9vz7iOfwSDmOOhSkhgLgazV641c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797595286; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4/wm+xzpqhntakrM10SAaEIPvyPYURJ9k5+h9D4NemI=; 
	b=G+D7x8JgPqqr9pNfL43XmqGvkDpuvP4Gi8e49Nnyf7FNJlGvJbdVvgTGWrDfyDy2jXidgoUaLu2XCUEcyVZAytraRjDreFP3L0svP5GvbUYLr31c43dkkJO3fY3AGtntwGgcxPkbUi/82T5LYrrWiCku6VmcL9Etg1u7xAiHTDo=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=UlpSpkwAEYIiplRviKH0bFTpfW8/dfAlSJ64aq13//2XouZ0yNIGE2TOeYaCDj5qenLaw6sbxGxOWhrFzL4k4Vz9xrRbzCj3+YdYCKochrQf0zhmUOLhapFgrpQwz8bcYsrVcJOF0NoxlUWBiqFmJuIz++ivwGhFtWsw4ritG3o=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=4/wm+xzpqhntakrM10SAaEIPvyPYURJ9k5+h9D4NemI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797595285064570.3396448664655;
	Fri, 18 Dec 2026 17:31:25 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v4 0/2] pinctrl: qcom: Add Camano TLMM support
Date: Fri, 18 Dec 2026 12:01:13 +0000
Message-Id: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NzQrCMBAE4FeRnI0kmzYpnnwP8ZCfra5oKkkti
 vTdTRVBVDwOzHxzYxkTYWbL2Y0lHChTF0uo5jPmdzZukVMomYEALUFK7u3Rxo6fKPo+HbgITRt
 qtMFBYGV0StjS5QGuN8+cz26Pvp+UqbGj3Hfp+ngc5NR74dUnPkgueGuUB6GdqWu1othiip0AJ
 RYU2fQwwH8DiuGcNwCopdXup6HejebLUMWodPDog5HBNF/GOI533gyycUsBAAA=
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
Changes in v4:
- Set .i2c_pull_bit = 13, so the strong I2C pull-up can be programmed and
  read back (Konrad)
- Link to v3: https://patch.msgid.link/20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in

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
 drivers/pinctrl/qcom/pinctrl-camano.c              | 1496 ++++++++++++++++++++
 4 files changed, 1637 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-camano-pinctrl-0d8fd5eadb2d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

