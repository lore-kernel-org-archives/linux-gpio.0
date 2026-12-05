Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452767;
	b=Om8EpdVb5fvWlsQC7kJ58VxVNF9wCDSlTD9J/DsX03sepkqeBh9SdErhEpkAXS5Nc2u3
	 6TU0K24oWyVRT94Qq5C3EnUUkqfTEZxDh0C2IZdARkVm4GCtkjqP9zvFQe+a0+91gGIup
	 NKZZ5kAnCa3zGxEe91vqmevHYr1P5Ar383npr0G8A6gB7Q57a9hWDSChh7SGnh+AaY8Y9
	 s9WlTlY20iVuerp8u/i3chuB3CgCpzQmrSFwZUKO34XeMGkkjH6BhehWl2KgBcDz+w2t9
	 JP9DVUDP9PfHpd5uJpXo+Y0IvrGFA3Ko9ohGrd7TTyzb3qQZeTFs7FAnTwXGyYFCc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
	b=Mi7jdf3ivgl7OX34orM0oOiKXb7i3UzPhC2qrw87LrjCPhzAlSFUI1KTHdqhI8S/9/VZ
	 elRXsWOZoNKsS5xcRwYE3CqSx1JvppQUuqLaugj8PFFyQHPGOi7M8J3QvIhjLEGy9LC3g
	 mVy2/CEI7ky9rB6ZkzzZhrpKjXK7sM4p82F7saA8VgYTgNfaya75dpchZP5CuXXEwyEqK
	 GIKrIlDzc4w7Gk7ITpfK3Y1iJ2Vgs0SX3VmqksNVS7jYHdSvlyBd3B4+nz4K8pyOp1OTo
	 K74W0ktGsheFj8SxxNuYubnziNRDTRzsmkrmD9ilqSvFnNo23jDuRFdG3SNblieKXkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ogXZ5Bv;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5981A606A339
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5981A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ogXZ5Bv
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1719785c88.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452766; x=1797057566; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
        b=0ogXZ5Bvv88aNUJrf7hOzxQBpwSFVuu6avQM9M/FQI16Xf5ktQzB3J11wVQr3m4+H1
         mZCmpNxo0Ir4qC7vj3rTvUoPoHiJUtPDA86FCG7bn4WC5meolfFDb94lMiO84irPe1M3
         IEsnhyHg9NMqNNJBAezr0s2gQ0llFDKdxoIevCD+3rKQWnO/oxZSCA28CkauLy5yXsfl
         ndMvN8o+h5Jir+dIcTgopw1iNayZm6UQldruxI5FgQdciERzdNqC1E3t5uGoZVjeLC1W
         Hoq9bDjgATAsouN/qaQJpvS7k40Gio4WBRxHbD+Yw6fNQtUMszwYCeenimQnP3Oa4mTa
         9tQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452766; x=1797057566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
        b=B7Js3nNHTv+st9nKWMYBlt/V+63wN7jGvah0QdvZECyCpAaAdySEj9PpHgtF3HQ3hv
         pVuTGCI4xlWTwGy+rkjkvPL+xZ2sI7TBV0Gj3CoQMY6xq6aD1wzu5h3baCiemN91C5eW
         uQEppIRg1P/uVJRL5nA12EmjgePFjjZdkiXegXnNkJ3S1PtqjKQq+ZiY854oJSkzNAkk
         bdg8EDlcdre0i4XxIDZy9VOG3EFO8dNXGmuNVxCRo7lc4X7nMwl98UXvxCe0jDSuE4ug
         jE9IH0HoiW+hN/JUQS6UBl8SKM2o9hAgJ4jIa8LIHnWNG1JcBKPxkh+hsgAn3DtUOrwL
         6hFQ==
X-Forwarded-Encrypted: i=1; AL+hErFqpi19KM8ARUnotIjD3tHLlU+UbSPiITeLvAE0RMkIq7dBRutxuGbs8FU3zacnBxh+acJ62Xq/SnqA@vger.kernel.org
X-Gm-Message-State: AB4q+uG0rNSO4fQSMQM33qEhA3vXnl+5V55JC+4M6a6XMxdZ0SV+8st/
	usTBZaEmMLNAIcEDrFFIQP4s9WZcS4jV2z+oT832yngU1apDjs4+6CbI
X-Gm-Gg: AZFdTZdx4MOkxm8U6xaQSgErJHaV2bEl9GygOmvk7e0eznfOtc542xtBzwznPi9ltIc
	sifJ2IzZ6mny8Ex13VmIEFnHSXKjRLZOlPBQ1zA1ZomCds3CqHI7yBSJOpdr11X/5q0qh1QVV9e
	i7qjOH/BLlKPHDgg+RDezTlUzlswUfCxMaIXNu+Hzy56dki1jm/CLyc/JcNGuAGhhngX3vQrigH
	l2IRZ2sP/YbtBeWP+3/+aPe8G1HWzBfUyIA3N31BJwiUtGk23WDa/5a7DmdwYTv+PbwQwqiRIsu
	H/AHcz4fDwuVAzy/OsNBe37D+avdMwy57ANKx3rKF51fzgX6n6Z7P/bSu+fTCO0qM5BhChRMqTS
	LxgORdvclEDoy2qOy3QkEQmS0Keax5HUV9nVTWkhZbaJFyTLojAMycXnt4bPzCwNgoRi63MDUq7
	9y3chpgDAG+UGz3NtfCNMyVy7BJwMNWY52MDTQ6hTYQJgMDVZVrKfRIf+p+KyvGxtZxTFBWczjq
	P8E4QYhpbNCrkJkw55SVBpITo6f0JgFNyctkqi2BMhDdAr03SAUAVrmSRqa1fGY5rdMWwJlq6NB
	DPa94IdUUU9SjwxPRH4Q8jC231KNO/2vAI+oNtqT+b5yLWHXm9AGCRVTKvCo4y/YnBKZu7T0beO
	MVJJwCNgt/zXTARFuog==
X-Received: by 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr4271092eec.26.1796452766486;
        Fri, 04 Dec 2026 22:39:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:34 -0800
Subject: [PATCH 06/12] pinctrl: max77620: Fix firmware node reference count
 underflow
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-6-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

max77620_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max77620.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..27e0fe9adcc9 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -554,8 +554,6 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	struct max77620_pctrl_info *mpci;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	mpci = devm_kzalloc_obj(&pdev->dev, *mpci);
 	if (!mpci)
 		return -ENOMEM;
@@ -572,6 +570,7 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, mpci);
 
 	max77620_pinctrl_desc.name = dev_name(&pdev->dev);
+	max77620_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	for (i = 0; i < MAX77620_PIN_NUM; ++i) {
 		mpci->fps_config[i].active_fps_src = -1;

-- 
2.56.1.987.g2ec0ab4260-goog

