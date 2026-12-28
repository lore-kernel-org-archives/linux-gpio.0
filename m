Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501607;
	b=mtEMrdix2LfLcofx++mGsNXygGFqGWaPipdrM6wB5lPWmtPniOpOH2KM0fGAqCv5KlHS
	 6I4BBDoc7pzyQZe6wUUh49YYMMd28odF0voF9fpPsBOiS6lKDw0J5ttZGyZAWlwcGwx4m
	 uw9dhr4rMvJtwU4KhQd+zzD6B8qkAw9NzYb0rOTOLgHvIZQSaNTI29+eD/LpeV0kG/1yJ
	 PKbX83kL3+LwyFm1UHaTaXTZExRGw1Gdbf1TYeO+CXLBOeQvcGONUXFrqcavyB+pfiEz9
	 I3h1kT3idIm02O3vSS5FkeZm6eM8h7ZdIQuKHzftFTFn+Pv4zMb1BhTrAYls0UY7esA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
	b=rKSWbVp/TAOSoZFNuUBihVCbDAaudFoiqupWrqdB1LQjou3Tk+lkzk8hvJ4jO/adXJB9
	 yE3/sUFYhZ4c1QlwVhkKwT5p2ZIYOUMLCk14KTtbyR9op3Hntk2mQrSTgBvb1AXfVd7Ew
	 2BEbinLGfK4iBNAlYp/alcP2woEgJM4vNdl3mFfZ/3GVVFF5sG3ztkxq1xpaSwg7b4BKs
	 dQQPXc2N4+1FFhie4gVSTA9zC9w85MfwoIOxDqxybPpleCPOW3ULWBflX3afTl+nTZc83
	 d1IVXeMOLPoOBeQlbgjqRb1oi+mz8Bugnyt5gFKxGGNeKQp41ekz7s4Lc3gwJKMscMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpp7xVGL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D582606A330
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D582606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpp7xVGL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso37952595e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 15:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798501606; x=1799106406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
        b=xpp7xVGLLrNTFHO0AvapYE0unGOpUNE5DvPZelnuhV8n09fRN2ktmMMJZbThPe2Mwx
         13I6eHYEukKrViToRCyyK+UzhF86aP5xGccyJxOkp+x7LwkPuGl42/5FEavXRBVQKNBU
         s54v/x8TR/Zriu0U+FaqXQsM/VQJLK/MkB5zpUGvgL1axsHGNkEKTXZjw7ZOdqG7XTSm
         OszYBfC9h9ZKmdHjs/Dswc3wxeupWug1RwK7mODYClYyYd6srOhuX+it1U/2LuCkVq1Y
         H1qzN9snCtdctJ+yfNILz5EgJkfGNcJ5highetY0qqQ03kx4sLb4jdL836l0NbcfpjeS
         Q5Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501606; x=1799106406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7nRiRQIQzIzg/xQDF3bBtm5cWY1bPFu7WLjmv8Rmuo=;
        b=PAI2391y07Z1xa650F2iaZYsDc8v7Sq1z4uF1/hbTHCwJHIdV38sGpq+0b5iKTHLwO
         hV1kLBYfvZSrtLDTancL+4rrrrNsg8KL5ycdSrngLwtpmnsKsZBAiN/czolMXeJ/vOn6
         1cSy02+W99NItl9Na/65X4SwVOSOSXZ/GjVfKD/wym0YY7eAq/DHd0coPaFCP7hae0Uj
         HHBONzarr5ceRdKbiItAvsubAdGB4ijeMu+upVIGOESBdXslRhEFfwJBGLCq8SVLIH+Y
         tbmfaZqoopuNoVInKLo3tBj7advzZKFpnuke40+HXv8KLT00bYt3801lFcGqnituDY2a
         VOUQ==
X-Forwarded-Encrypted: i=1; AL+hErEWlqSgS8lX9z7uR37FS56EeAv/Nhqo9GzwsK+VimcKRj+WXo+Inqw4hAw0EII+lswfCpe2jJoZorRP@vger.kernel.org
X-Gm-Message-State: AB4q+uGGyQYM7TEDrUr15NwjHDxqeWnYThIlgHq++adqqfgECi41R+9Q
	ZomWDovi56bxSUCV5TxtqNYAU2YywdP5EwpCjr8a5aPgmpKJdqYgGseq
X-Gm-Gg: AZFdTZdm5VVpsrCf9Jr/czn92XTkZ8pTR2cCv3kUD3uw+GnGBt8pdQkMuJ/xq72oW9g
	FmnwJJNc+nEnjSWXhQKzhhJ56GhrbrMnKu1TT1EcIUMaE5rGuaIEvF7HbTObDT2PLhcKvUmifZ6
	MeVFh8Ad70yOyp/ucrthocHCss7OX1tn4JH0WGSKdhnKkgpRxzhrgHE5ehq0ag8Ikpks09vM0pq
	ijyBrKqMhMKNqGMOsCDwS8JbjTwVG0VnSZ0YUG8fbOXRxcTWvPwi5C/Hx90hH99jF3xAMOneE74
	n92WWJmUXfZd9yakj5HEruYW0bbJVNoDqI64+7qRM9D/yzy1kQDnNmbk2JL9DKHEWEvGMabHRzq
	3KcayigDms2uy2auvy2Ao5yC0tQb3ZrguEzZbuERc7HMbXHkNzZmY3gdfIzfmIKu0gusMdd2Pwd
	yglsjsP6B++DXyXJJe6Seq/LkUWGHqFEfltCk7jqE4XEkiFDkPYbbndlG9onH1pKJZX5DYdSBme
	+mf9/ypiN1i8T0F2ESZS6nEdbw80vYX1RQgmXGW5tDhqKgpr6+H0Oz1vT3NhC7QYRLe7J/3GkOU
	WcKftotAcHIP8GExjMWxHzukIkqBzODjP3YZB6uiY8TiAXwToO4TQiyOWe1lyPBavjAhpYUIAZ4
	lrLzzNQckVkI/+SqhUm45UvmAiv7f29NEhG8PssjSwhGJs6bEfX0Wph1vStjIaai/fNE+rimE+7
	Qdpu9pVAE=
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr269868985e9.4.1798501605835;
        Mon, 28 Dec 2026 15:46:45 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm37910476f8f.28.2026.12.28.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:46:45 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: shorezero@proton.me,
	Mingyou Chen <qby140326@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH] gpiolib: acpi: Add ignore_wake quirk for Lenovo Legion Pro 5 16ADR10
Date: Tue, 29 Dec 2026 00:46:41 +0100
Message-ID: <20261228234641.6575-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261126104936.GO191152@black.igk.intel.com>
References: <20261126104936.GO191152@black.igk.intel.com>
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

On Thu, Nov 26, 2026 at 11:49:36AM +0100, Mika Westerberg wrote:
> Then when the system enters s2idle and
> the pin 4 triggers this only sees the controller wake and brings the system
> back without even running the second level handler.

Hi,

I have the same pin 4 problem on a Lenovo Legion Pro 5 16ARX8 (82WM,
BIOS LPCN62WW), but with S3. The 16ADR10 and the Lecoo N176 reports are
about S3 too, and as far as I can tell the draft only covers s2idle.

I traced the pin 4 register over one S3 cycle on 7.3.10, with an external
display connected and without ignore_wake:

  acpi_suspend_enter() entry:   0x00057c00  (nothing pending)
  acpi_suspend_enter() return:  0x30057c00  (interrupt and wake status set)

So the pin fires after the kernel has entered S3, and there is no event to
handle before that. In June I also saw the wakeup with the nvidia and
nouveau modules blocked.

With gpiolib_acpi.ignore_wake=AMDI0030:00@2,AMDI0030:00@4 the laptop stays
asleep.

Would DMI quirks be acceptable for the machines that use S3? If so, I can
send one for the 16ARX8.

One related problem: with ignore_wake set, pin 4 can lose its interrupt
enable bit over suspend on my laptop, and then HDMI hotplug is missed. I
sent a separate fix for that, "pinctrl: amd: Don't lose INTERRUPT_ENABLE
over suspend".

I have not tested the draft. I used an AI assistant (Claude) for the
tracing and to help write this mail.

Lenart
