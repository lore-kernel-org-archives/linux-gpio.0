Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280412;
	b=QJK5AzHLAgPtn7A+6I9puNgeqItSc6W3chk8Q16kbUsAYJs+ksJTUuT210Pvau49TbB7
	 iboKzj7ihyqFKXsGxdOQJ3Dr09qkXIw2rF+O7td4TW/mWAtTiHcDUPX/ImohmMSM7ivhA
	 FsiOUmAWYE7WlQ890f0iZpXTRKeIHfm3mjd1nhqkCHv9IG5CrqJRpiAVvPzwU2Fq+dDRV
	 hS44dhfIjAAKJyKCDoks7WUeOPCCqWvJ43iQcvVNC2HZRfqCuXe77gH7WW3gorIFVFQnC
	 CAoANRyDMIO0HDQMhzzfaZOcFkM237WkttZtSnpfzOsWqTjmPPvwsuy36s+iMRjk9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
	b=UoNQghIHZ+5aTIF7eABTT05SzN7yyqsGt3Z2H7HVUjgAsZTv/CysmYlxHCfC607+yV60
	 hz7x+/euxOkErlpFs7rqVayIWcJUFS9/1PJKOxVbyF58aqJ/YCKaho1pRJrdhVbuq4dV/
	 oBCkt0eVieokIza74Y0RdF8iU8oAESSQKgX49RBIhSTfXHjAjsgaLj7wkFGgnYL0G47jG
	 LbMlXwIyH+QNHKeAcBBujxgUPnUC8hTlFaUcZeRtNWEYHJy7XBduZ3G3Js8++zsHIHsJf
	 qqr9eL1uyZqwQ3KnSgBHiwHp8pBVtcpWhlX3Ub4W0hXwsZHOrDkC3Ai1ybeam4MF02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiNiySx3;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF1B606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiNiySx3
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso7919858a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280411; x=1796885211; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=tiNiySx34oSSFATIXuHFTAdL2E2svjRjLtOTh/I3cpUFgae8BBwbRL47Lms7a9qp1r
         UaVCN9qf2VyfgSx76JT9nAS8XMZX4iR7rx6yiTdX9nYwg3Q5GKpvoOZTBoF0KoKYo3qA
         x6KJxh550KDkBCVH3iPJ5hRGXqZayZv9Toz5odw5Gor6Ux8l2GdecJYQw1AaVkpHMvtz
         H/Ea/r9xxR0pxqihN3qH1YxrcwqtyEQ1vgzqTdIAhahxe5FMlUP4wCVFDWE5PnoSqATw
         0g5eF4hiqNH4fNxVu6OJfpfOPX4tpR0VihIzW2IQVxUkymrvdjLkzMUaElJc38gEngNx
         117A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280411; x=1796885211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=n6ssJ+TXMrdLSlDyM1XkR5N6tjSkoYkkoVbQ9iAwjzSzeAch/GCGweXQ/Bf77pEt+N
         TrN6dwHuAVBZKmWYOH6hK2tWYnYxO8iQuGV7pqdZT/qNZI3zYPgaOHRKWcKuENECZgQB
         nz5Inb+H/qMKhNDWo0IvPvnR/d9U2jWGj3Ylf795FFJ3GFZkYCCvY/SIeKLc3Ycnax+5
         Ig12mynhnbx8DYq+JsmpXzSOe9Ok5AbqBxwU3fUyzr/6AMLXbH5pT/k9JwG+KW9ygGJR
         p3jvBvsu1wZEvoLvfSEPRJVBvCIV8Bz729CXNRCR31G1PLZZRAE1F0Mf4YQtv7FKfOlY
         mLCQ==
X-Forwarded-Encrypted: i=1; AL+hErHsfgBvddY8ZTWBDcW2ysIO0q2/RmGLJk0Rmr2EhEx5G2/dP6iCdApHBw+oTOHJlMB4Jtmiabs/2eh4@vger.kernel.org
X-Gm-Message-State: APuU4Z99nICOjg8cd+mNGsNcKIscaDX9qBXnOybpBgAy0vwwWZpsqjfL
	TztVf/Trf2r5F8h04dm63JLC0wg+YduiQngiILSuFvjRJ6HjeRETgEeO
X-Gm-Gg: AZFdTZdv2e0GIEHH8zzQjy0mJ0l3TsjWG5R+WPtNvNVUi/RiavUCP3Ko5or2R28rR1a
	eiNIIclaXnpapTztQ6o8WJ6zUDqzelBFrt6XFcd2/o2yjOM1rk+pyP6wmBp2bwLgKnl6LBEvrIz
	UM+ofuo15ctPif+ZvpfvJ0QDQ4kb0IQr7jpEPux/PoRZ5ojtiCsgpoQ6VNLwyxEaYecLBjVzvz8
	ZP1MeyTw1wH5VcrlJJot5na4l3Ut2dVtIQFqXsrOysZUneMLYaG2ZsvXINMKbRjgqMuGBAFi7TD
	pK0gkcxhBbr/1Q+VjuW9KMD4APutcoFecYceNXmKxcX0zSnzgyyunnBb3Lp2mySRuwEhw6kb4NF
	5qaI4U297I8dunoZWkk7Le/T0MfegR/LtIyUx0srXufoCPCcMpDS1mEEw336kvCzJDHgDmBnkFi
	Z1+BxwMaV+YiGD2bvldqoefXSCA6qFJxbj9sV3sbUrOygdkPeg29+KZj0WxgRDATmEQxdY+alim
	mlNEouZosWdcEHF9mx7b7sRH6bD8AtYx1+HPMZ02YQCkS/52Tz5KLkqrZ+G4vTgbRzjzPVyrP25
	0ykooKN4VgXq+HmVUkFA1fzzNCJWedwekl0Z1jSTRt2DXp+OWNmK5dKle6P40AGzqdH6imTQ082
	ydGaJ4ETaIQPaqQlF
X-Received: by 2002:a17:90b:278c:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b41c97ac78mr45782906a91.53.1796280411001;
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed, 02 Dec 2026 22:45:45 -0800
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIABkQEWsC/yWMQQqDMBBFryKz7kDiwqpXKV0kZqLjIglJq6J4d
 6d18+F9eO+AQpmpQF8dkGnhwjEI6EcFw2TCSMhOGGpVN1oGx8QRTeY9BoN+DdERet5Q25aermu
 08hbETpnk/pdf75vL1840fH45OM8LgkyFoXsAAAA=
X-Change-ID: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Several GPIO platform drivers attach a parent MFD or underlying protocol
device's firmware node to their own platform device using
device_set_node() without taking a reference. On platform device
teardown, platform_device_release() drops a firmware node reference and
removes any attached software node, underflowing the parent or protocol
device's reference count and prematurely tearing down an attached
software node.

Assigning gpio_chip.fwnode avoids mutating a registered platform device
during probe. Calling device_set_node() with fwnode_handle_get() leaks a
reference on re-probe (unbind/rebind, module reload, or deferred or
failed probe). Using platform_device_set_fwnode() (introduced in commit
8877c06885ce) triggers a WARN_ON() when a secondary or software firmware
node is already attached (such as an ACPI MFD parent with a secondary
software node, or any re-probe on a software-node parent) and does not
exist in older stable kernels. Taking a reference on a shared primary
node alone also does not prevent device_remove_software_node() during
platform_device_release() from detaching and putting a shared secondary
software node on kernels lacking a shared-primary driver core fix.
Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
gpio_chip.fwnode was added in commit 990f6756bb64, making
gpio_chip.fwnode the direct mechanism for passing a firmware node to
gpiolib. Leaving the platform device's of_node unset also keeps its
uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
conflicts on rebind.

Update arizona, tps6586x, tps65910, twl6040, and wm831x GPIO drivers to
pass the firmware node directly via gpio_chip.fwnode while keeping the
platform device as gpio_chip.parent, since MFD core already propagates
any parent ACPI companion to those direct children. Because cros-ec
sits behind an intermediate cros-ec-dev device that does not propagate
an ACPI companion, set gpio_chip.fwnode explicitly in cros-ec and keep
attaching the protocol device's firmware node with a devres-managed
reference cleared on unbind to preserve acpi_gpiochip_add() behavior.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

 drivers/gpio/gpio-arizona.c  |  3 +--
 drivers/gpio/gpio-cros-ec.c  | 26 ++++++++++++++++++++++++--
 drivers/gpio/gpio-tps6586x.c |  3 +--
 drivers/gpio/gpio-tps65910.c |  3 +--
 drivers/gpio/gpio-twl6040.c  |  3 +--
 drivers/gpio/gpio-wm831x.c   |  3 +--
 6 files changed, 29 insertions(+), 12 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb

Thanks.

-- 
Dmitry

