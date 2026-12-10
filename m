Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926362;
	b=0ZLRIoTgmfx6qoX5iS++eWHMrLSViwzaSjpqEPsf8jekH1PiiZ7wv/llu4Q+o7r1FoEj
	 RiUGkjtNolkW9BNj0m/i2/WPCzJa5Cy6asuAg6gi7Wd++0l9ExLe0zmqtgi8Tq5qsdpG5
	 Q3TmUAcvMxDmUEnwUnMRssg7XKk4bamdHRaEHQQn6ibtBFAFwjjGYsCP8dY/u8743EDhV
	 SFBtfBjKY7cgPZsHduFHFhwNGSwLo9W0JcfuWJ2YpQU7cnbFmKlefKzhPx1B1g+h/HDl1
	 v2YKKnQcd/xAdWUGJNuZCeb7eA1+/3j3fJuRJg3IUVoCF+TFR4ofSGfDIJqe1/ymSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=;
	b=pBUfVFTiHL8ziUSwhxMg770lrf/nIdOc3EABK3B+4aBYG0nR45Hpua2/l6QNusQmYkti
	 RWZDPkVdtby5FFWiq9GvBfJhb4DPlQv4sfqq/I06ssxqUZsv+0YE7n68VNZsdSNZoBD9N
	 s1m/8gj4M2JooJwDzJfpIGQfEr9Q32WQu/ErijjwQxc9tXCYInJMl9RMw0wzDrsGJjgkU
	 bRX1ge34YSXqwS46UWwGEF3PXsZY+y3NiZZ6BCx5RuJtmAK55kWU69mcjAlwbz3mP6d/h
	 TK0pCUfeP84ZoN5gdqtYD/HPgfpGNXq/ohmKoGuBMRyjJgixmTyKe0zcPz5pF2YW1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPY4eVq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MVRY//D9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211D3606A68D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211D3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPY4eVq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVRY//D9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWxom3228281
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=; b=VPY4eVq4flyu1WU5
	mjO2b7e3pylz2XBNloQFCIpbFf5BUJI4qF6xaX1a6NDXNo6K7xJ/kAmx0ibkbPtp
	aDk2zKGRNyinKknB415cmM7279+b5iHzBbNcPJMm58nf1n110BW8lE2BfV62ScYn
	EU46FqeRAlBHfNoyECMWVQXf9A1OLUuAkdYbgygaJrAbZ+N4f83C5PytHaCF7ZLf
	SVaMMJE2FToHgH+H0MO0wAQ+aPIsMD5hM3N8OmpjQTEHBdo0BJnO1cNd5OWcCEer
	3GHoDF/Mho0zeplYbmtfvXH/XCp3nFH90aa2yq6lsWELpv1knTtf98qAujOdJsVO
	XVtUEA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg9a2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:12:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so18505eec.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796926359; x=1797531159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=;
        b=MVRY//D9fbWSZCsFKKAlX0Mqg7s09HzM50W+nxtADF7Of51xJtg1FdMRr+Sgndm0a9
         LMIpSXSvFk7Bm7Aae42x8cnb+VlW4ZGOkkZnituEtYd6P4amNypHjVIvO2OY8ha0aq6I
         bSPUVCozn2yIoUg15iYEQ0jD6BvHR69aV9K8IK5GY/oCblD8aH8sGgvfXiuw6N5/2ZW9
         /7LNfrtOTYW83G1UpuaJ97UBm5sxWtfE5/b1egjZh7mBMYMN3SmnDYzt8Y0H4MtUNc8g
         uG1G1zwMt+S9ZoTq0TP25RzFiVq9yZ8tQtBNeNa9IXTSRksgvyC7/dMoP39qwy74Esm9
         vSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926359; x=1797531159;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdQhpQTMO/7Aoz+b9WL+i5PnFf2LY7F5vWmLJqY+ZFY=;
        b=qm/Z6XsKgaeyXdd4qd4/yOtwK+x5bwKQnn11T7Uki+++UEOE4aYD4Amf4XotAoC5Og
         0BtnTkWtGerzZDReNlRZhzOrzaOhQaIyZMnecQ0HPI4itrTpIDoOtAYVVUMLVDUqocx2
         sN8V4NYLWzh9F0UhAboMdIQ+3e6IEmGNEFMjObkXGLJO8TftvXrbUlYvWOqV9okmLC4y
         IpWMuqxM3hg5xtVj7Acm5iGAxMox4IjOM9/tLIxKqaQYa+grirEU3M7G4VLNTbhYb9Gc
         /bPfnGAGf+9ZgHulSFakgGj6vE1zR5jYpDSsfP5bBzqxS3ZVHkzltlynIWxpBpvPBeZh
         S90A==
X-Forwarded-Encrypted: i=1; AL+hErHM5pWxrAEi1LLpd4oVI2NFyfRtghzb4hMyEPezsQNUkzq6jkQG7qvK0kI8axPD+PXdDBHHGMUWKAPT@vger.kernel.org
X-Gm-Message-State: AB4q+uEMxMYC/GNhgBUR/PMqX/StNXq326R9OKSfsCfuS+PsawxR2Czk
	TQZEHR+gfTlxy3SceV/9UFey3aXvPDglL5MwhQ3IAYDeCtronQsu+/ndQXFFgOzg68XLe2Lq5jn
	Mk6mz2TzbCWvadg5C56Xxcy2x7bD7J3fFx97RPvfAHCcYWrcQdRFs/vPh2xC+tqE8
X-Gm-Gg: AZFdTZfoKvlbSvfFy8zmfWQwvVwT2b2p2IuG5q5gU4g1Tf7r2uqZtyv39BnJ1ri0hFX
	s48CRCZxJ2cmxdRmWdA06vCXOR5jNi0qDMRbxOzHWyCzomMAz0i0slyKPFaMveAX2+VtPbnZmKZ
	7jbShuqYWKTRJwYd9FsyrYbbufmpDqWQb0b0eeG7zzM0gq0Hdo9rNsxuyQidq/XEbMAmzFbCoa3
	SEz+PPE+2dpedDjCs0at9fElYfpgIQOKTsleix9EOpRxnnb+1V/W7o9YxYgRg7o7fddUj49piqo
	jM6NbXX3ev7f53Y/5odWEsiu/bJix6BYlk/y/G+807K/RjEP6lITSzPWbMt20l49LEs/loxmX6t
	rZZf1tB1N5uJ8VvDTgwu91t9MoUxuoSz3S+4fI13nd4aQfix519SnkYyuVkhwsy0wkKLzvep4Zg
	==
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id 5a478bee46e88-389bc4fc8f0mr6774927eec.7.1796926358648;
        Thu, 10 Dec 2026 10:12:38 -0800 (PST)
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id 5a478bee46e88-389bc4fc8f0mr6774891eec.7.1796926358070;
        Thu, 10 Dec 2026 10:12:38 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm21717460eec.21.2026.12.10.10.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:12:37 -0800 (PST)
Date: Thu, 10 Dec 2026 10:12:34 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus
 Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Jacky Huang <ychuang3@nuvoton.com>,
        Shan-Chun Hung
 <schung@nuvoton.com>
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Message-ID: <20261210101234.00001c30@oss.qualcomm.com>
In-Reply-To: <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
	<20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX7rVw4nRnwTTo
 YUFaDqv6wT33+L8ASbiSa+Ay3g6CeV/DZXbyJkkkWWH2xMCkq2qt52HgNi5Yeub+6jBv962cZlb
 zSGJkUfXQtxFKYPXQh9PiGzmTc/Xt0sDWDsn2+vpNbtu1FhpMYp0AXk5XhXBRcjDCYwFOxl1Db8
 gP6gd/Div9ZpuSnPTLUbPkSCirXFghHutNcycIwc1P7QX3DFRJ+0YBo3vUIXXJ6iR8mg3+aebkT
 EXkNs0cVBhX7RGHFCJ0Ovf19GgjSWk/zArhd1sdQ2xvcjhzkbcz+VRNZpXGXsVjD6WzvI8F66jb
 1JJ4FNqOw0hfpuQf/yIIk5RdQ2ZWxqSwmghxECfmfYnO0osSwwwZuilTILTCslxogZRyRMhqq5/
 O49o13VodXeNQMQjS1Jw0/iI5QkXdtttlSuzTVq7KkooPQd2rxqi2WYal82jWbPj3jFHopOvWGV
 fMsh1Q77Op58YPNJFPQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1aeb97 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QyXUC8HyAAAA:8 a=HnYu5jUqzvObn8AZXWAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: DH7x8UvdTTe31-B0qH3b-6PVs92VO4j3
X-Proofpoint-GUID: DH7x8UvdTTe31-B0qH3b-6PVs92VO4j3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX238Zpv9cKGw+
 hTTxhizx0ZDj2FH8XXV3+VodwquZ0eMGtDTLGJUb0sJprtPJrfek3REoZXyXx017eGLd3h0pdWs
 QoRU0XBUJxbZCtMZs3KjkHyE58Yuksk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1011 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100072

On Thu, 10 Dec 2026 10:06:09 +0100
Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> Since GPIOLIB provides a helper, no need to open code it, hence
> replace that piece by fwnode_is_gpiochip().
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Hi Andy,

Quick drive by.

> ---
>  drivers/gpio/gpiolib-shared.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
> index 7625f0ba1683..2d61cf21ab52 100644
> --- a/drivers/gpio/gpiolib-shared.c
> +++ b/drivers/gpio/gpiolib-shared.c
> @@ -153,7 +153,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  {
>  	struct gpio_shared_entry *entry;
>  	size_t con_id_len, suffix_len;
> -	struct fwnode_handle *fwnode;
>  	struct of_phandle_args args;
>  	struct gpio_shared_ref *ref;
>  	struct property *prop;
> @@ -187,7 +186,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			continue;
>  
>  		for (i = 0; i < count; i++) {
> -			struct device_node *np __free(device_node) = NULL;
> +			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;

Whilst you are here, any chance of fixing this up to match
the guidance in cleanup.h to declare constructor and destructor next to each other.

>  			char *con_id __free(kfree) = NULL;

This one is fiddlier to tidy up as not always set.

>  			struct fwnode_handle *curr_fwnode;
>  
> @@ -197,9 +196,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			if (ret)
>  				continue;
>  
> -			np = args.np;
> -
> -			if (!of_property_present(np, "gpio-controller"))

			struct fwnode_handle __free(fwnode_handle) *fwnode = 
				of_fwnode_handle(args.np);


> +			fwnode = of_fwnode_handle(args.np);
> +			if (!fwnode_is_gpiochip(fwnode))
>  				continue;
>  
>  			/*
> @@ -216,7 +214,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
>  			if (args.args_count != 2)
>  				continue;
>  
> -			fwnode = of_fwnode_handle(args.np);
>  			offset = args.args[0];
>  
>  			entry = gpio_shared_find_entry(fwnode, offset);

