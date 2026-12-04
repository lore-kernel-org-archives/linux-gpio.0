Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390619;
	b=2VrorkyHIDqVdw+OvfpqvY2ky9e3mkRsyIjZ6E0X/CiRW+IhnxLbcoNam00cb15Hk7s0
	 +Oo1XlbphWrn+o+ejjWeUDCp4DTrM9pVUyKAjJ8S2V1EAIpq3LqaQha6OSeSnuzpMy+A+
	 7W1GRQNxAyqSYVRg3SpsV0KldhXh8JX23w+Dk6LgsB3+xrxfasgzkX3q00x8X/NXdyGKf
	 chvoaXXFUuyONgEGtxEk+RRGcB6BIcSwhNpjQWYAetgA6VdVaFvkM5hf8Y5PC0AWnMtS/
	 30JOvPqxs5N2uDZFVF9czkzR2KlQVknY8saQ3H1VtQ8CoBj32gOiG5dwtFyhPjhB1Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=t1aT5L0GxKEIhwm/IDZ736UjvjQJ+k0tFGTH+3tUE80JxyEm42fQM+/it2N9g392UFN9
	 +uUp3k3GCJBq7fa9RANbYqylf8ax4uBcDlF4USmDCQ3LhA5tjVR89pqrP+9hhEUxGIFVD
	 v0zo4M96rkCmrTzM3h6M+4/VLznWNn8TP48te72SPu+upBoEcoQBgL5MFdEBrl4aAhOL3
	 ArddebFpHfFp5d8SsxYbq9PpECPOzHeKMRt2AXH+BhWah5COEb2X18F0zD1hYI7c7PQp+
	 iFGbT4bpeNsX28y0sE0P+MtHDQn7vhzq1vibzStuX1PDiT47nXo9HLlbTCNFIJgP8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306F4606A335
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306F4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so948460eec.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=mulYNQ8pVOqzVA5Z46vGVjv3SyebkN8yEHCM/h7Mnf+p+AJZZCQt0FrNDOF7ZtGYpx
         w/f7Bnz1mt1AdnZXFqp9mNWXTTiFdcS14Wt88UGZOcIUu0HZ8RDHLxkySdSWmNISa9Nl
         7sGNNX6gcI1C2o7qk34dr6pIGHzcEtY+6WOz3SpjK6VzLFUrZX24lWTL7eZ7kRHTlRB3
         yMjXFVx5Y6n8TN54e4H47suQvqQfFnP+tsw13Q2XzEj8XbBlKvPy7Q9Q2atCL17MMIMR
         EkBZgtGYBTD4uTzyqGv/SvQFKHAbY9G5Lwg268bJgSV/DxT5xvVx6gfrXQ5E/T+WlZAy
         6Rjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=XAHBZz4WCDri+1BsQerquyCx3UD1GSTYNICZhP6qHlTAG5PyOpvJcdy7Rii1IYax75
         qCuPLkRDigQizilFGgaZybPScdfaOa5enfEh3ibVtR7afYFehEpm79K6wj/oIPMMP90D
         NSXMhVz8cRdO7PJsjrYo3ofEvjBXcwaPzJ2IjYyVtBAdiEHn37u+WMAjbXQ1DKEuzWZe
         v7Aspf8k8walJhUn7eO0rImU0HMUj+yHLxhZOi5KKNCwjhzbTiEFkvHcuF+EI0tCfwhX
         bzV4KJmTdtXMnJCce7QFYFbHREY1AN/LODBAwY9/Fdf9Zow2G6Bn3Y9Z5Fz7XxgeJPcn
         v1Eg==
X-Forwarded-Encrypted: i=1; AL+hErFd3VG99iIKAobcRbfoMr6bJxyXwChpMpPynWOan4mcB3UNH9uRUl5fEYFss1G+NrdjF18oOK2W6E7T@vger.kernel.org
X-Gm-Message-State: AB4q+uFa+X0fkPytF+y62qEx74r3bIY31FCobanT17iN1nFKpqdpa6iD
	XIXnxc5DNVMROpiG1V+J7aCC3pAHkLk59HS4Vfx3IzecbQJwlcaYwDg=
X-Gm-Gg: AZFdTZdxxqm1BJJcUJsqLnYjlgs+K1JFFrOoPGx+Vxj3Rd14WK2LpEyuSJ+304g1elq
	wNEaPPDjiKUXxy2Ym566QHEJeLkaZt3r11E/lj29e9Bi2CTopPBjuETpwpTUT0iGMul4Y+uKUI0
	GvIPcPjADI8H84V9mB0Xd4ReMyNrbbll8fXIOck/24qsF3XnBRFtugNieeBpaY/qV1L3TdL2RMs
	EEuIc24e041AdtRDvDB0jHWV+c9DtUYMO5ZoWeSta2XBUyRBWgzPKEf1dVgKoYd4wghcnUikoRB
	FFgzQS+n+9WZovkzvHVytjpeQfkxYoETLODAeKQRsOcgwpPiqIoiakZIhLMSYmVYEGUo1g0WG19
	7GSFDdy4TrA3i+K6WaF5pphaMv6zXBGawCLfTrjA8z4PFcDAfN/PVcj/WGuYHAjodg1obqVwJnT
	x0jwx6MhiNJYd6cH7p6Bj/B7SNwtP6x/8aWSdnFVkxEr9EI+tSrhSXtXNS3EPAw/bmF0G153aSK
	4vDTHerjwL0AT1gm26+ge2OKYfTSXVjXeB2ZtSbNAb4BByDBeuNucVbrdVLyiiq6tjeioryV6SM
	BHKIrHWXtrExKSPmRw9EwU8poSnO1x1QWKOM5ZWXWAvbvquaWLQV7hf7Yt1Gbw==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

