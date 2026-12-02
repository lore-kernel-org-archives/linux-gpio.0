Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245664;
	b=VI5B9VltvQE5LsURIDIyL5uTZuZ45YIg8cEFhKr+miFKjhk9uU2Xv0l5pvwX2PQQ6JjW
	 U+1Sae6K2eoX89HHhdFW0hKQEwijvhSHlOR6eKvDOP/wRP8zNumwBShgC8zobjIEolKSF
	 svc+dkcSKovP/s7NZiRHlg618DpS1fpwqd+wKJLayB67FRhj+eo9COCzHGUwHmfSsarWV
	 /mARfR/qSSXIDpOEe2WtynBkwgv6yH1QF77f2G3LQ2IwVUzFNZPu/OBj47+wLei/fms6X
	 xpD6tFcv7vqv9/RYPSlIje2C/rgrGrvKGbM9y0AGtGuCnoitAvZcwaeYQZN0plPoK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7X39u5HHqY9CrWsPOUav56QrMs/L5mYXWAIgVNgvqBA=;
	b=MQICb/mNmq1NY3Z5Dbg0esO8aRl5nbVLvAfopvIrnBOfDwoNsgrm0h3UJxzanucwCyfz
	 GHTMgAFqK8KKiG3qWv+bDUjXVe8pKZWEW1q6rqf0aNxYo5mPn7PARmo93erSADCUXbuSl
	 49YYW75WWkmTWjJOoqoaw3GoluppFFhKhwR20Pn2Y+9NfRudaNfwtahzpd7v+Qe7O1cP8
	 os4lZJTgrBm82vcugrYY+Xl7gNHrVcnlmgy5lMIy3mZzO7Y9rYHqbPS5eYEfmLwu8SZbK
	 8L71goC9BnbCx8d+i2+UzxNX8I4L76cTI6WAgqWovIpCzfpZTGvuElniKyp/R5tEkBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BLXl7F;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE57606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 21:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BLXl7F
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-53ec92375d2so7911430b6e.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 13:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245662; x=1796850462; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7X39u5HHqY9CrWsPOUav56QrMs/L5mYXWAIgVNgvqBA=;
        b=u8BLXl7FLcGW0hhAj6hwAlc+Gcy7RAlyZHaNpsBpLXGg8f2z5RQJBNwvzZuDDPCfw5
         i7sB3JQPic8jlodjVIMvn8r3VuIqIKbz8Id2dIBH12IJhCZ/dLtUX+GDxN6+FKPYgWfx
         M3i9al+GUSq5hWwBZ9DxNn+mm33G8x7AwJNcJYiYZPV4vqecaJZzIxHgaWZLrEaOTaa5
         7ua8Ky2kxmMLwdiNyzrnWfRAmlvhDGLIIvBkLklnuoqXkgl5rgVLZknyAjn7l/DRR5cv
         TLZm0jXiFFbLIVIk/OQQhX4sYCfP9m9mMSoenpVyt2mstjgn7C3NT/snzV/fymmahSFR
         oaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245662; x=1796850462;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7X39u5HHqY9CrWsPOUav56QrMs/L5mYXWAIgVNgvqBA=;
        b=xj9B2SGP2VXREOAUREFA/P74Kbkc0A5PF0APKLls1hxUH/k86tR2yZBVvwXL7syFWt
         nJI2FYr5jP7OZNdzSgggSD61E7caRrAX0VZmG+jqaeicwaHxRrpH37YFJYsQQJITFP9E
         xnlDPB28vv9vzZJETBnpVbgfTgBX12fiZfwviYMTQcUJz6lpcvjeKMZ9/ZXRDCs3QSxY
         Q6zLZhz/twJOCo8Um9PDUm3cffrUUR/Bm5T4cW1H7b216N3M34Qx2giFVTniUKcBEAvv
         lPxkRTPWRwYa77vyKRUQ/ZvZsNJOE8J43AJiT3RL2FATJ5D/MZGGCsN2HkPQvwOOEB9V
         DazQ==
X-Forwarded-Encrypted: i=1; AL+hErFK3OVybHRFaqtN+98IW2+07Ve1uLHBxeyhhnu4fBxn8J1cRtMmxG4/gqB1qI5/FLoTPOe62jUKDArA@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fgri2Y75UGFHXCYs34uIIL6Ht5GzwCLB/xcyrftaBPfT5blt0
	YIRAJf4/ADfZ9rSRIeENCZX8uWJO4QlF4znmH8P4P0LapudKhcib9bGJ
X-Gm-Gg: AZFdTZcj3bYHk3On0wRVa3i+qe4UtA9q9YNDMxxWET7T/3c6OarMp0N5iUQz/CHXRQ4
	4nEArABrR0ZfkLCX5wqzwjPck+H/fxQOytaPnoDQh6qK3x+v/vwTNbwJQtiN0DWxmVTgYJ8YDmp
	ayBctZRxpz7ARaQf8Q7miyt6Yq5uda3zeJXwM6qHuTLuzD1lEHTzzxYVhII5r3nrf/i4LtJIbwY
	s8aFgd1T26ChZ9AF/OudH1eRYbV4Z4paC5lHq8phLySHtHVcKF/K23jhBxZhsx4GTg8Rxn+M3NG
	WH+1pmfjqVfuhOEu4GCijqgI8QXUguH/A1IZ2J/W3jsRgMWvjX/YQ1mtoGZNRC55H8dfUNCfFQ2
	tOACsFkduMrONR/zeKo9awTKO5LK5OnuF7qumz5kBRt+97t2jXZ2ltCl2EFRk2jvgWwyOzIs7bO
	Y1Ng/GJ/M2D/+0IHGjhxSqmc5sgwELFMTzXQ5gSNEIyDRN4h8XRJ697ocGZ6GHtAQ89MXeuLjlv
	zilCsiQ5MNIU27RGcW0wTPoU2vLwp46A16RlDeCCHgBrQjn6UERJ2A3l4pBDQcPB/rhVM8gzCI6
	A5CQYKC/OODRHJVn1jycert1wbHXoEYdM2rvWx46T4XQzLEc0w==
X-Received: by 2002:a05:6808:1496:b0:4ed:7045:d3bc with SMTP id 5614622812f47-57a0b03bdbcmr47007970b6e.32.1796245662584;
        Wed, 02 Dec 2026 13:07:42 -0800 (PST)
Received: from [127.0.1.1] ([185.153.204.24])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm31659562b6e.13.2026.12.02.13.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:07:42 -0800 (PST)
From: Payton Fack <facksweng@gmail.com>
Subject: [PATCH libgpiod v3 0/2] dbus: add optional D-Bus activation for
 gpio-manager
Date: Wed, 02 Dec 2026 15:06:28 -0600
Message-Id: <20261202-master-v3-0-08bbf2ce59b0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFSIEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbm1hcklqkm2KSZmicaGaRlJSWpARUXFCUmpZZATYoOhbCLy5Nykp
 NLgHpVqqtBQA02N0IagAAAA==
X-Change-ID: 20261202-master-d4f13a68bbfb
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 linux-gpio@vger.kernel.org
Cc: Vincent Fazio <vfazio@gmail.com>, Payton Fack <facksweng@gmail.com>
X-Mailer: b4 0.17-dev

This series adds an optional D-Bus activation file so that dbus-daemon
can start gpio-manager on demand via systemd, and tightens a related
meson check.

The first patch fixes the existing check that -Dsystemd=enabled requires
D-Bus. The systemd data files are installed from the dbus subdirectory,
which is only processed when the D-Bus dependencies are found, but the
check only verified that the dbus option was not disabled. With
-Ddbus=auto and missing dependencies, the build would silently skip the
systemd files. Assert on dbus_enabled instead.

The second patch installs an io.gpiod1.service system-service file whose
SystemdService= points at gpio-manager.service. It is gated behind a new
dbus-activation feature option that defaults to disabled and requires
systemd support, since on-demand activation is not wanted on every
system.

Changes in v3:
- Add a new patch cleaning up the systemd/D-Bus dependency check in meson.
- Use pkg-config paths for the install location of the D-Bus activation
  file instead of hardcoding it.
- Make dbus-activation default to disabled.
- Fail the build if dbus-activation is enabled while D-Bus is disabled.
- Link to v2: https://lore.kernel.org/linux-gpio/20261029154623.387575-1-facksweng@gmail.com/

Changes in v2:
- Make service run as gpio-manager user
- Force debus service to use systemd to start
- Fix dbus-activation systemd dependency
- Link to v1: https://lore.kernel.org/linux-gpio/20261026221323.2235111-1-facksweng@gmail.com/

Signed-off-by: Payton Fack <facksweng@gmail.com>
---
Payton Fack (2):
      meson: fail if systemd is enabled but D-Bus is not available
      dbus: add optional D-Bus activation file for gpio-manager

 dbus/data/io.gpiod1.service |  8 ++++++++
 dbus/data/meson.build       |  7 +++++++
 meson.build                 | 37 +++++++++++++++++++++++++++++++------
 meson_options.txt           |  6 ++++++
 4 files changed, 52 insertions(+), 6 deletions(-)
---
base-commit: b1071a55288d595a80709204a73932eb19a0a400
change-id: 20261202-master-d4f13a68bbfb

Best regards,
--  
Payton Fack <facksweng@gmail.com>

