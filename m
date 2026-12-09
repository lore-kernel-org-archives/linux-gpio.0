Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808276;
	b=l5+AHPCqZ62e0Y93wg6VzR7xzDJqltQc9YtcHi3M8oJAmL/RbkX4aPu3/geG+hMncUT0
	 duvsApeVOYebkS8mf5TQF3AzsqNyy36kshfdy2v46jQLzR6si1oE/c0mcXBrqQ0OiBzWk
	 nnri9AX3VOZbynUNqLHNCv+q0mBreT++SmrOFdn1GuUpaQLohcYhlWB9wz0gybqEUUzUe
	 o5F6aku74c+izLlgmgNIJHCi3r+dTuzhHl24aUzZHYA5msaJQPwfaf18JqUZu01jC+nJt
	 N5euEYngPp/f++ZdMXlNEmmViF6SGE64XN9dltRBu40Ng0UKQUUOzoZjINQKfdacNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
	b=QK8aUK6goMqjzMh68xR5uvtK5SkhGT35cG+i8m4/pt7l2Wyz+Xf0kcgAUpjCqcJlN2Fi
	 PldtpWoXcSJJIDT8h3mmu0usZPIRq3R+f24mKXXGuFHeEboR0PotEpgYhCECk8ZG8i2vz
	 2JN3TZYu1tCGY0H+wjDmYzRI0iYmFpvxPAudS/bdDAdlP/3ezuqbdi+qPO6mb7utmlxT/
	 QKb7sreba46sspam+vg1SuoUS2QHPax+PWqqnKj0j1Q/gbeWNbSv35wZz5HsmcbaK+L9k
	 2f/3Y5PBBi2luvPUi4CDumduuptfIuoBItsRtM3sO9Yo30j5TS7vgVSSMJk+rqMW3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvnmwKpP;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DA1606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 09:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvnmwKpP
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so484799b3a.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 01:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808276; x=1797413076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=XvnmwKpPEgqM+w2MQetZXfhOR294jnk0GtNVPuQhUarGmysYQwZOa3YB0i9MqLsRlJ
         JmsJxaF454FfUPHXCVjqkT70Ny1WyuWgcwoQxCprD4eozU2tFfbuZyY+tEXzO5FR8zYV
         g+prvc2uBUjbJg/0uaFXCBBDFguOuTrtq1lbgJxv1W6Hcvx5LFX+DeArY+Sgn+8dCvfm
         t21mln4Ysjj2i6uzHccqDeA1vkA3tIAEsQga2+IZ7QlDUSkVZMCxQbBeexf+GOJYrCuF
         vHAi/pMPHvfbcJw2uJ/JpmDBf2/qaD0FFs6vyHXpSG2h7MO4vl+Ou/N0m3oFuOr3rsPQ
         ErLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808276; x=1797413076;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=zsz+6VZ8a8izYicRSYubtuo9CttTcCroxmdLn/EJ6X75ckIQ8JoVE2ZgvrWDj6STJm
         c2hulElwZsrW68wJDk+1K3ojZFQoi9KVz0cQDBd+CEzaigLeusCIuNx2u5/XJoxMvxcH
         plpapBU7A6esW9SOXDtDl9sWfdJl7YZMauwn30lI8lQeyX54HhnW7doxBzxVNr/XH5L3
         q7NbMs5G0FCzHiSRGW1FVCotBy5Ndw8oxvCEYA6OVDpN3/38r00LaDXgMP+/Ht2YF16u
         J1kbG9bMrbqs9c+tn98j9X2KBm8ydi5GPh9MX+hbry1LwUEGVT2alAiY4UQb0xXPtr6i
         bBpQ==
X-Forwarded-Encrypted: i=1; AL+hErGhIvpqbAV6qjPFUL9ilXAVo1r+Okidgy+TB98hOKzsFwbuNH72bI5G47TeJhpVswmfNuWtmOwkZ2eX@vger.kernel.org
X-Gm-Message-State: AB4q+uFMck7Jx3atFU39QmEjjxjeC8dfA3p0iDz6bTfnxehSd6vQ+nz3
	BmHram1ZyyIiMBe4A+m9+L+B8CvDF2Q+WE5uS4Dr5TE6E+Kyo6igdIxN
X-Gm-Gg: AZFdTZf/Oph2aD5xJgkuOIYLxI3I6+XfmkI2KKknxN8bsiEKnMossrk/okRJm5NdaDn
	cyuJgg1GoknQ3nYONb3NTwRK6u3/PTpOrz9kbVxYvSOAnlhJ8ENFLGakroJrRUSuGrbzKkca92x
	ESMhtP84aq1woHwTmMpcid9E7rF+pfPfQG7QtstsiA+rb50uKnHAarrahFitBN9aM1ay0pKgMZ3
	iPlAlvf78SEJb+WxexE3rBZLhAip4qvlJAfkKkrsW1c1XbKKQy34g+sHuU/Ts0BEISqSV4VwKGI
	7w7cH8ojTEp1HBdCUb5AXRgWIOac5p/H7MJU+2vugfmn+XWDTuJkIMKwKkO2JSmic/ZpIisJm96
	tDuwRTjPsMY6dvwTMh3ANHfmzA9ECFpsaz45DDzW0zmq8kq5UQxbsdYi2bKMaWMp7im9TtjFXdO
	xaMuqsV/8tzaSCVl3kJwHnkavRPeu+CB79qtooUdwPhlBPQyBztpWLfeDPj06oDuSmskSOfuOQ/
	sePbBASCPQJ78BjHXRht98gZTwt2N7lL49sr02m+9RG1Or/7AStuWdjVl+s8ZUf5vED90mYy1j6
	7jzOhQtl4Im8ErRhbzfIKVHPWJYC6jBybmv/lb9f00UCIH6tUw==
X-Received: by 2002:a05:6a00:1793:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e4fbf89cf8mr2646546b3a.34.1796808275552;
        Wed, 09 Dec 2026 01:24:35 -0800 (PST)
Received: from ehlo.thunderbird.net ([2601:647:5e00:4acd:5db2:5fd0:518d:1356])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88ff213sm1313003b3a.7.2026.12.09.01.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:34 -0800 (PST)
Date: Wed, 09 Dec 2026 01:24:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>,
 Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>,
 patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
User-Agent: K-9 Mail for Android
In-Reply-To: <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f> <064ce56003fd08a2e4c8b5bb3326c001@gmail.com> <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
Message-ID: <9F67C7A6-3C8D-432E-A315-12004E0B389B@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 9, 2026 1:14:08 AM PST, Bartosz Golaszewski <brgl@kernel=2Eorg>=
 wrote:
>On Tue, Dec 08, 2026 at 09:18:46AM -0800, Dmitry Torokhov wrote:
>> Hi Bartosz,
>>=20
>> On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
>> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
>> =2E=2E=2E
>> > > I'll leave the decision on combining them to Bart=2E
>> > >
>> >
>> > We can keep them split=2E Do you want to address Andy's comments in
>> > another revision? I'm fine taking this series as is=2E
>>=20
>> Please go ahead and take it as is=2E The only code comment was a line-w=
rap
>> nit in patch 6/6, which does not seem worth a respin=2E
>>
>
>It seems, there's a comment from sashiko too?

It is benign=2E Uevent will print (null) and nothing bad will happen, but =
if you prefer you can drop arizona patch=2E

I may look into how cleaner test the node (or maybe set it up upon creatio=
n) later=2E

Thanks=2E

--=20
Dmitry
