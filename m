Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241762;
	b=rlGGVuusZ815KfA5kqOnBEfTKWtHfmM8d6lDlQ/+DAm1UV6ADRhDHLwjhqm0KzcQGEgS
	 xKkSxVnmGrRsQ1ifCKQf7Bv3+jCEbnsJzmnvksaZY9DozaOeXp+Ac3oLeUkf7DVwRxtVA
	 4jry/y+F3HVVdGf23rlDn8Ae7hbGa/Tqvb/xAgop55M0jZfekLJChUYHwkSocNYImhhvA
	 pUq+oABpQrVG5Tf+bvAxnjIMS/vzXEKdyPeQK9qLL4fV/qorl0UG16I2Yl3Nk91V1Q9Zw
	 18gL1NBWvpDKGEhF70AyhmXz9obhNNnF73s/jtJDScp9Gq2Rzu1WTiZ7oGEOJWpZylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
	b=eawsrpqrCFC+JI7Kz0ZidymzhtwP49+xEeQEB4kJVrLqOLgXmny1uOFtS0E38ASK7pZJ
	 gtaTSDC7uDQgT77CGzj5FUSgJDA1jfWFCykYFJDaswbyhbFnB7XKqm+90UruM5eYLoVlP
	 LokEOQr/pCP4+INWngnpb7btpwc55Vqkc/IU08wOc4upi62Q575nj/Bm6CcxGGAaaqnN2
	 ug/YnCw2QbaDMFrE3kvsFQXiXI4QZ4K5XyPlolsGJYd+0Nc+GIM6YYqwo1BnGcXfxlNyr
	 1Jw1nPJvoIvEDlbAwRPAaPu4p3VBh26Dm1HtPZDlVEPehCjzEJ09dygKh5XLPDRJuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ku/m8Ldy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65673606A32D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65673606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ku/m8Ldy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UtXe1068733
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=; b=dFtDydtuXdrNthNO
	3ny9W6Hm4uZ9JdP7yjlr5/pc2ZUBnrwXZknUCu5GH7xA2g4C7f9zbx+EJVNaGTYV
	fKKwJU+FjpvtuAORZMuo20S6ZXPUkgLlZPaUhWxtavM3lQZKENHQrPKHVG+7tqgV
	ySNRYSsSNP94UO0kpS5f8oQK0JDNW/fEwjPuNLOPowk+z/3eu1uruS+7igpmZ0nl
	PxqNBb+518mnleoRzsxkezHyCXDaES69P0MDCyCkVDLRUXec7mbRqn0xFDvjwKiA
	DgR91aHUJna9jeKHiuyJ0qArt57exi3iUVJSPl1GAKTd71vDk9lHYz6NwOYPh+yK
	2nX3Sg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt5dv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so10624121cf.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 01:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241760; x=1797846560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=Ku/m8Ldyn7Z/vyGq+eUv5kXYOfBQLzGPiMLJJLoWyDLQa7xZnnuzeOrJm86R3hqhkg
         7A3+ggJVIOnCUHaCAVRxHu4pefzJOTrbsm88xl/Lcdz+iPj/46LciE6EsfecWH7f1PWz
         WRu9rTM7fFgwaVdmzFlp2V2CO7gJTJagvTIcyWC3Yqf/Lg4pMmP3NavPGhdfXJC0/Ui2
         pCf4Y9yOr2uuBzRqJDVUa5aPGsboMlqOGFzBCbO2wxfejGVECtgqnOLbwYrAmGdmp9MC
         8PlGVEL/rjSNM76rgCeE8tlSm4+70mMF1EY1FmQ+b4tggME35GDlIZEXODDXlxftklyw
         rGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241760; x=1797846560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=D0grrxx4O+sU/9/tbPfOI8nCydauV4jCwIdjAU5yVQFJdtxdYcLocaOAOUi5nqGypV
         ZhDbv81DbqjpF2ir2XmsT2kk9nc3s3PIJSg9JgR4SKkJ3zbSeyA3glOHknC7LWJnqlUc
         T679Yz1XRNQOGLoOAWN94Zyas0w9DHvwbNCGezuJl9ov3cvjIjK1vV/cVojMNumVAfp6
         BJImq8kHPNtRVJq0q7tUOx+ahDtZMDlKLLs5KTouh+HaH1Ir6hiIPeDXyB41jtI1G8ih
         aSSqr3VElqPl9lBEsJaALgxOQAzXZRfYpbtECchvTY02cv/enNNZVXe4m5/hpXiKmvJR
         n6ZA==
X-Forwarded-Encrypted: i=1; AL+hErEh4meV5JpikKW0XZmpjbRqTJzcFF640vLUaBb+v3Ks/Mv4AhYqvJ69R6llR5OzTBY/AxfL6Sj38WeS@vger.kernel.org
X-Gm-Message-State: APuU4Z+tM6X34vb1c+eKx8wrFnTvuSEZd29jbXNWR9Tfa8eRLLDLK2yO
	AUqsaxyfF8prH212n3Z0SxdKhCL2HvGo72QYn1/5pnr29T9bvsWRio1O9lQEtohQT7QLNhDO12x
	Pu6SGprDlqbyuv04gVVZHRJ6/9M8DL8HCw/Erydhfj4WyhpsRDmVJTRkyi1AuE+S8
X-Gm-Gg: AZFdTZfbOmlIFtGTMA1wgmcREIk4o4YVMwfp6gs3uaEUBsASVoEbOgFQERe6thEnWgi
	XNeevnfsJECrZLUVQbdPyY6BhEiB1CU5viH73IZQP1SYHA/LODOeeQMEn1OB/z5iXI9xhPLRVg6
	nncUrt80sGECrl1mk0NfkInwcA3eJ4uQ28h7vMs7ic2ZsImzOEH/Va8zqIfdTaC5DuXH0BxxD4I
	ksxua0fE2yGcXVCIgicgiYNDbusyeM/crT5rpoQAW47FOm1dXOB7SLhH0tH+tHnN2iuNwwhmt1A
	I/7q3A/a7yjGe4ZkNKPHDmljZHLXoRU+nLpS3Xk2bP7rMvmzFlcZbKzObUEIHhRxC4Fuj54YucT
	zvx3jZvkx+1Z9G7uINL/jk1IhLFMCtW35RjpiXSjIXY5zBrSU6kdtfX6bPjGioCIimPoYXKo=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200801cf.2.1797241759611;
        Mon, 14 Dec 2026 01:49:19 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200371cf.2.1797241758992;
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm155746966b.50.2026.12.14.01.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Message-ID: <c677c545-663a-4d57-a353-e0bd7b7d4f90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:49:15 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fbba0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX5KTn03pCpTsa
 YjVJXwmraovYQmOe0qF9hVcjHXW+7B1RONxyE/x/Pn7OkWC3/jtlL1l/Vlceai37nfnfKO4QuYe
 /FiMh3wDnz2E7vWTLTKg39u8cGGJZkKGr2Qo/RseoXzVPMX9yg+Ui28Swvc/9UHa7m2VkU5Wj8/
 8a2YsKbUIlyu74v8fKylUdLKL0r4gW8fLns+9MGLd9oQRD6izRWoMTZVt5r2QUOmXUEGEqBBQA0
 U/yzETJ242XSa3qrZq5S9SL9t3Gg+LgXtUrjEQNjsyBGTf773YsyPwPD8qegmswUZyCyIiUomeN
 Cy8Khq+GOIWEXCjqXcZz+fJlOGrnPSS/0PW3vZj/HzEEsjyQE2fbUtkfNbuMjV+nmSf2MFIK9Wr
 4allsSkDddcdQVLMpWy7sNX9TauITg9LpVdENeu8SBYz9ih5Em5buIPrL8oGFj/P6pnZe8IoPop
 usl+GJckLe91CbkaiQQ==
X-Proofpoint-GUID: zaMkFoS3HYwNFDHd7ZJjrqUJXOqS2TQ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXzXgK+HtsRM4v
 WPQpCnfH+0fwZUDCORtBa94M/lWRW+PXBfgtnW97OjPajLDKM08A8X4Y8kIxUljfXX9pOTaHxIK
 udG1c6880uiUldHF4+ePB1Vd7rwul9A=
X-Proofpoint-ORIG-GUID: zaMkFoS3HYwNFDHd7ZJjrqUJXOqS2TQ-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
