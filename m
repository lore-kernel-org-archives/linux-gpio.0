Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163301;
	b=X8V3R0c5SfQBElh/uoz9Nnh4mucJpufgd/Lnv1ap8qkInbo6hBoEUsUgHSSBq3jD/t4S
	 H4YArqjcAsnkPx2xSURA2YHWfFovzjTYK3uW6ZvqE+6yjNzRRWpecjDCtQBy/3ijjDQGv
	 pQ9MHgjz7PDUjvtf9nlt6mL+P2x7Iz79zju3BcGOWmfufNaWymSuBiTgjeNfbH2FhSk3n
	 BuS9Lq4DssYpD/SobSdb2CHdSgTxTI53vTUIYT9SHYwbSsOzKlh/RZ6Ktvmhu68LIZX+O
	 wQzOJ0oSBImbe9bavhdFTLePSqgM1kY8CkTzpXt46OZLq91r+/ktbhZL4Hieoc7dL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163301;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=atXDyW275U3FoY00nx6XEQmetzDprVY9Rmqch9MfsKU=;
	b=iGpcW75RM6tfnjrzsQ2msI5UHlnihv4lN+32zWK/I6/SUCNCgcEROIlczFtlmAxE3l1/
	 3VNGiBvFGE/4oMyrObz1NMLYEaopzWRQYOzKyPBphPzl828HWxG2+5tEHycJc+QnaDRqI
	 Wxp8k0Aa+nmt2pobPEXsw4/MIBrTlnmwlv7DLQG8E6S+w8xiFynflV8w/IvzIt4/KnMGS
	 +4kTWHNy+bAuD5qk/LRUgURVzrJTc2gtWw1fhalMLCRmx+xI4sA1tOEmfVr9RzKSzVwf+
	 6KsNbEax2RUyy2TMKKOdNEAJehDZhMwXcQLqFbC2Mj4WMCZpxAQFtdiFtzdRjJv8Q4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gi4kbM4a;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9088A606A31A;
	Fri, 25 Dec 2026 01:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9088A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gi4kbM4a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163289; bh=atXDyW275U3FoY00nx6XEQmetzDprVY9Rmqch9MfsKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gi4kbM4al9udI0MZAVjj5yHlyD8kI5/cQyhT09ZJUNS0E20kt/wWV0Uojtm7DQpj2
	 IVTAOn17jSUvhZlddzzvCRM+X/h4El5KuWbsysWzc1naRA7DCuexJAroRHd3oEH41v
	 +MwF8iAOn5lBMcWrt022OraYAcrn6Cw+Q5dGl9xY=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163217tlyvq04op
Message-ID: <tencent_8BC3A3DCD512E379B17DDA035AFFE60D0B05@qq.com>
X-QQ-XMAILINFO: Mf1Q+P0GqW6MJMEdgoP38a9VIGspBrOUQ2PeKBpoKlgC4lWPHEtSMK62M3CCWr
	 gyAwDaxp2VnK4Zh2D7J/dAZyOmdttfkJlOBU79P+7HpsXH2w71USGKQPhKFTdUwCf8EafrJSkfyp
	 zX0o3kqnn4gBQepVnAypl1afHuVI5f/lxE1F0FQ3US3mn8v4AVQIZr2Fn+Zh44IG410OVpMzYF2k
	 pOFehFzU3ix07j3hq0qfj6y+kVoTh2NslnpxE4AMXDZcG9ExTk3n0bV2oq1AcYcQzswCQUAo0gPS
	 cmZXxsjxAshopw0Qg6pzG6BYwmKbg8GIpKDe2oeJ8md1z2kdNIcwW0HH73TbPUZWFFV2e7PIzP4l
	 7mZy/i0mCIQxJ8vOActUPkFYYb1dHxrJsggKpNBDqk6MLwhUgUQ5U/pLwuPnOfN5EV1eHR5HR80k
	 OIQYtHnTwqRBiXrEU5Ah3cIJWE55hNKo/yPxfcgoPNQki322i++Vw8v2d1f/0QBYmFI/4wtOKbSs
	 IpuEw/ZkwsJ2w9A7VIRcoydVOmHQTr3zWHO+I+vMpFOyGV0UzpyzFdgXi0e34Lkg17jnmf2DAaC8
	 sneDGEZkbddPPaSGWckBC/JPraf675lfwAKAC1dMqY91s7CYKOIr0owpbdRJoMhk89nAVf3Ix1UB
	 i5KIeKn0ZEdLd9AoplRAlZeok+6g9OQdnwLHDyWeKUxI+yjL+inVR5WzNI+3/2u5dsMD0SN6lWR8
	 JY08jeeeBUWmXgs91/cDsu+IgMFereWUoEORJRLUxNHMx4isMlDt+uFkIeT9wVj1HSYX4OEvbiQV
	 QiI6qwutoHl1JqoROIVEmj3f+8Fd+nHGnv8TZ30ldP0jon1mX2oSs5THjjMN0J83QENo4iYt5cUq
	 fDYUi0lZuY/dTAa/b+3lIGUt6bctiMMJrYYYiWGlUniZPS5puj5zp+WU+Ek7b4CBPVf4/bPGPmBY
	 2M4H6i7gSRBjCJua7fUm9W2a+bWqA0Yh4fTe3kamCgTgUw3ilahWi6YQF/3LWlQyTvWmRkT4tOuc
	 wtKluXrCNDZGEhowwvCeux/l8sVtMl7GZA5c/Wt1oL0UY/C4rUvjqf2exRO8nebLeVK/qfT04mH6
	 3glcJXQ96Q7Ag8oW/ecqXcZ84hplApPswHq2SAc1WRgcPOaTqsqLCFVdB56j1a3Kk5PwdWs0eakG
	 uiCxAKkiyAjpmgj9QsBmLsvZKuhMFkgTRK0yWeM0LImVEqfz/cbuYUbqdP
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com,
	895761900@qq.com,
	dave.stevenson@raspberrypi.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	173039613@qq.com
Subject: [PATCH v2 4/6] gpio: waveshare-dsi: Power off the Freenove panel on shutdown
Date: Fri, 25 Dec 2026 09:46:26 +0800
X-OQ-MSGID: <20261225014629.197-4-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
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

The Freenove panel MCU is not reset when the SoC reboots, so the panel
supplies and the backlight stay on across a reboot. The Goodix touch
controller shares the panel supply and is polled over the same I2C bus.
If a reboot interrupts a transfer, the touch controller can hold SDA low,
and the MCU driver then fails to probe on the next boot.

Power the outputs down in a shutdown handler, as the Raspberry Pi panel
regulator drivers already do. Do this only for the Freenove variant;
waveshare,dsi-touch-gpio is unchanged.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 drivers/gpio/gpio-waveshare-dsi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-waveshare-dsi.c
index 781f4b38c..f33c87a12 100644
--- a/drivers/gpio/gpio-waveshare-dsi.c
+++ b/drivers/gpio/gpio-waveshare-dsi.c
@@ -36,6 +36,7 @@ enum {
 struct waveshare_gpio_info {
 	const struct regmap_config *regmap_config;
 	bool read_id;
+	bool power_off_on_shutdown;
 	unsigned int xfer_delay_us;
 };
 
@@ -250,9 +251,25 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	return PTR_ERR_OR_ZERO(bl);
 }
 
+static void waveshare_gpio_shutdown(struct i2c_client *i2c)
+{
+	struct waveshare_gpio *state = i2c_get_clientdata(i2c);
+
+	if (!state->info->power_off_on_shutdown)
+		return;
+
+	guard(mutex)(&state->pwr_lock);
+	state->poweron_state = 0;
+
+	waveshare_gpio_write(state, REG_PWM, 0);
+	waveshare_gpio_write(state, REG_TP, 0);
+	waveshare_gpio_write(state, REG_LCD, 0);
+}
+
 /* The Freenove MCU rejects repeated-start reads and needs >= 1 ms between transfers */
 static const struct waveshare_gpio_info freenove_fnk0118c_info = {
 	.regmap_config = &freenove_fnk0118c_regmap_config,
+	.power_off_on_shutdown = true,
 	.xfer_delay_us = 1000,
 };
 
@@ -282,6 +299,7 @@ static struct i2c_driver waveshare_gpio_regulator_driver = {
 		.of_match_table = of_match_ptr(waveshare_gpio_dt_ids),
 	},
 	.probe = waveshare_gpio_probe,
+	.shutdown = waveshare_gpio_shutdown,
 	.id_table = waveshare_gpio_i2c_ids,
 };
 
-- 
2.56.1.windows.1

