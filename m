Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416716;
	b=rYhPpqZxrA6ea7e/hp/Uqv37QIujvK0dzTHiKO1/RlT9bJVk6AGE9Wyj14qi9eK48oJz
	 rFc10Ll3xqhcF5Dozl5XCrrWXxFA3O6LBlm5BVMq6BVt9P8ymnpk74hEIcxhiNZ6Dj4OB
	 kEwjFxriPFxoDiK2UBxCl7tpz+pEU3ULcgrZlHlCRogJk1OqvvYnYczJKhYlCNQTAkhV9
	 9OqXVE9+grjSfqhd0ReV+0ujf+GvMQctx9hTyYzJL0awZ58WgHqSV9f6CrpMSAFoOjaXF
	 EyuN5CJA/LnAjdpwHcbqgJ27/jSqC+wNG8J+kn46KJrGCe3nWKjkhm2VV+cclIpwyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9mxm8+bzOTD3jtGejM+E/tJUrsYlUnqJrUwaC/niWcs=;
	b=34zEFAsGRvLuDM8IDdC0i23tH2x3AXCbJFKrTeYXh+zhCT49n4qTyI0Whl04PKbjdTQI
	 mJXzWjdP7W5UX/9grPjxyp5QKFLSkpXWXZ5YPHpN6hvFnAEwylcVXEogGQkx/IMRFZIhJ
	 1uutDOhJAluZR1IF/M7kHHamiN2L8gZlvN+1Hr0P2NafIT/Wu5q4SbwWgC0nhaLhaswZc
	 726DYa8fz2akpn07zfPu35ss/RqeoP29+cNh6rg4AgYmFYhF09Qw7dE8tKTWxw0wmuNUM
	 bp/1JUEYBbr0HprM83k/vnIxLTkpSgpKKkXrzGwdEQS4Y4y9Qg06fbMb3EPgpknItkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI3qYrj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DEB61606A33F;
	Wed, 16 Dec 2026 10:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI3qYrj3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DA8541F00936;
	Wed, 16 Dec 2026 10:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416716;
	bh=9mxm8+bzOTD3jtGejM+E/tJUrsYlUnqJrUwaC/niWcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aI3qYrj34duZlYeGMiLliS0LpJLcabnUDCmjx9Ti4zoIRXq/rddDxGI1ZeFQOo3c2
	 Gcr51OLAYPEl9Wof2Uqaqw/U/2qLSIMpFQAK3Ep0kURLE2HE1WSWSkPjJ34y5k2lXu
	 t75OLc+OVPFeWTSe7uwJgaRyz840qZtjLVbr8URpnUA/aoCrHhdN7bxqD4ievJyVOB
	 n9tb5CI1xf115zZd/jnYADo5VqWzQdpeKveQxOh9ltiRuBRCcQC+FcrKSqq0AbNBrZ
	 i2eiwJvaOk+NzvD8mmNs8swg5rNQvI4bWV6K3D/ahjXUTOm/9XaO9CXkzNFa9B90hU
	 gFf/rtA8htJlw==
Date: Wed, 16 Dec 2026 11:25:12 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Pufan Jin <cyan2254650260@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
Message-ID: <cfl2cqs3nz6fiprm5hgcpr3i7tvdrrpdepzooh2lmi4ldt4fm5@nvgtculwd7fq>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
 <20261213185656.204894-2-cyan2254650260@gmail.com>
 <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:27:52AM +0100, Linus Walleij wrote:
> Hi Pufan,
> 
> thanks for your patch!
> 
> On Sun, Dec 13, 2026 at 7:57 PM Pufan Jin <cyan2254650260@gmail.com> wrote:
> 
> > Consumers outside gpiolib such as the reset subsystem parse firmware
> > GPIO reference properties and need the target gpio_device, chip-relative
> > hardware offset, and Linux lookup flags. Doing this outside gpiolib
> > cannot run a controller's of_xlate() callback or apply OF flag quirks
> > and translation.
> 
> And that is good because the library provides encapsulation.
> https://en.wikipedia.org/wiki/Encapsulation_(computer_programming)
> 
> > +++ b/include/linux/gpio/driver.h
> > @@ -836,6 +836,11 @@ const char *gpio_device_get_label(struct gpio_device *gdev);
> >
> >  struct gpio_device *gpio_device_find_by_label(const char *label);
> >  struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnode);
> > +struct gpio_device *
> > +gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> > +                             const char *propname,
> > +                             struct fwnode_reference_args *args,
> > +                             unsigned int *offset, unsigned long *lflags);
> 
> What about no.
> 
> We need to find a way for gpiolib to either do what is required internally
> or expose the desired functionality without exposing gpiolib internals.
> 
> This is just one big hack.
>

Ha! I actually wasn't against this general direction. We do seem to need
this translation outside of GPIOLIB and since calling of_xlate()
directly would be that "breaking of encapsulation", I came up with this
as the next best thing and suggested it under a previous version.

Would you mind elaborating on why you think this is a bad idea and what
your alternative suggestion is?

Bart
