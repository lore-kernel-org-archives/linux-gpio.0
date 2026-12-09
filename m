Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778703;
	b=ULWOxH/6lf3OhYFHrjbsnMZuHcoGpFo4ZtIF2V6Jdo9pmwtR7hoXDRg+WBqKnSMgTv6P
	 EQPgvXJZ8DD14b0c42iKDm5qw8JivLukoyM+VgzeVUahkj7WbXcV6aiFSFtINFzFfBEj1
	 e9ZajuHRw7kMiNQUzNwrobJMu5kI+1j75mTChWR6S2cdPnNfa2eFnHhB2s31i3xeG9XMd
	 MfNv6MHDZ/HV4CqWJ2o5a64J1SwOYoE3l0drySIqNdo1FZokzsmiCjfQg5MH+cfJwBY+K
	 fMGBArcfu3Z2DdDs5hcvpJ+Zxp2Ky3tncQGwPiVYnqqMq1UBkd6xz4CHDE11X2HT5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KpNU3QmjE9IH6JT++GitN0rVcKNtGIGC+SVWAE22GUM=;
	b=DRefRBed4JgkQ6lY0dsTwgSEPvBzgod8t2Uy+TMuiy0iLdjpGa5UmPvknB97XtHl8kDv
	 kjDzQuwlsotHGLIOWz+x7zd5imytKYT7BjdG3UCnrJ1bdNuGklck0Cz2alIedpQqykQ0I
	 gxvJZJGUeQhRBdJ9yGHf4w4ZCbUQYGN2u6iet4RCf1m9aFh8YHSQjv7n9klGyodHvxBU4
	 DJRzESlxCAoYoIlPL49Cg+X5E8n5woqm5UOE20xcDH2/yDI2NDvaypkZ8Tl3UOC00ZRrr
	 PZyjP3ruXUZGgH5GmIM5t+L7PitVlDglQqQcbaxYXmnVtIw2Yiy4nyfCeYq6D6/wm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C933C606A31D;
	Wed,  9 Dec 2026 01:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C933C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=KpNU3QmjE9IH6JT++GitN
	0rVcKNtGIGC+SVWAE22GUM=; b=FniI800r+UgF9+8Vvh4D5ICcjxGarzXCu5NCa
	e4yRJWcSxheK09s0PxYZsO97g88Y1zCKI+s/wN7KH+W1dNaUaJXpAD7kt3cdf/5G
	dQ7p+K+rU1LCb8R9P0+6xGW6+gtwY5gm0u3yaOTW+muPK4XVUKUL2tEv1ldwoorU
	ZRHWXQ=
Received: from [127.0.1.1] (unknown [223.160.174.60])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkB2O8XIqhhr3SMQAA--.14837S2;
	Wed, 09 Dec 2026 09:11:37 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed, 09 Dec 2026 09:11:36 +0800
Message-ID: <179677869651.2730.11382613992999656693@stu.xidian.edu.cn>
In-Reply-To: <6flgpiebybh4vajff6jzxit6vvt26x3pnxdmrenqvtsoizdqva@23h3fzx3eyg2>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
 <sashiko-outbox-252555@kernel.org>
 <6flgpiebybh4vajff6jzxit6vvt26x3pnxdmrenqvtsoizdqva@23h3fzx3eyg2>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:BrQMCkB2O8XIqhhr3SMQAA--.14837S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Wr4rXw4fXrW8Wr1DXrW7XFb_yoW8JF15pF
	W8K3ykKw4kJrsxur4xAa18Aay0gFs5AFW3Jw1xCw4Ivr15G34ktrW7tay8Zas8WF9rJ3y2
	qr4Fg3srGa1qk3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bOuW
	JUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUCD2sYGl9BFAAAsp

Hi Bartosz,

Thanks. I'd prefer to keep the current approach.

Adopting the suggestion is not a local change: devm_gpiochip_add_data()
installs a devres action that calls gpiochip_remove() unconditionally
(drivers/gpio/gpiolib-devres.c), so calling gpiochip_remove() from
disconnect() would require dropping devm registration altogether and
taking over its teardown.  devm_gpiochip_add_data() is also what the
sibling USB bridge driver uses (gpio-dln2.c).

io_mutex is the driver's existing lock for exactly this purpose ("sync
I/O with disconnect" in struct mpsse_priv); every bulk transfer already
runs under it, so taking it in disconnect() makes disconnect() wait for
an in-flight transfer and is the minimal way to fix the contract issue.
The NULL checks are still needed because the gpiochip stays registered
until device_unbind_cleanup() releases it.

The cached gpio_dir/gpio_outputs updates that can still happen before
-ENODEV are harmless: they only touch the still-alive private data of a
chip that is going away, and no USB I/O is issued after disconnect()
returns.

If you'd rather have the synchronous teardown, I'll send a v3 that
converts the driver to gpiochip_add_data()/gpiochip_remove().

YuanZhe

