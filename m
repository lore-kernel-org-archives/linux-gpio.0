Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050086;
	b=bXApPQQEa8tZn3+J1637TchzwxAgXgi8ZHYbC9BTDJaqrRHr0oCjtdAfV33VovsstIu1
	 4TJNDO8lY85P7Pbd7KWTax6SPCVOETOzRr2WPuWy0icUAtm0ci8Du0lDAjEc0eQVJ/1Dr
	 HgZSGX0wMbcOT86Pm/izpQk7dI4LRLuCbsq62H+HfQn4UWy7MiN5qHvM62bVgncuNTHee
	 otMcf7RUnfcH4BDpeHC3ljxTHschnHmI5nxBE5dMlQLi+I1RPeIztglo5263pOvF7iYLZ
	 xaLNNM6gT4SVXsfO6RHMCQyJUC3Sq1M+3MvM8UvBo5SgCZ/mB2fIfhP1ykOmsCXWWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
	b=G1mgi8wqCnkDKv5VUnufvFA2+Q3o56h5n9Je8RlIpYioSJHAdwxvA6LAUtxqHfk6Nalx
	 AoLbnKfqJoe6MaBnm5gS0wSksGEjhAzaHjHVAH+sTo8XHuFQNYo0iG13Tqd2iUmkXLUSA
	 jvLabA0INQMz9QPAq9+NqgwFlJCyVkWno1BsENo/ccVEbMD4Rm+gnJn2WXAeoS9Hlzf1q
	 Rw76gcejyQfk/PeL9btKwXuS82Rbxvc0pPpgaAIXfQSg02ERIq9L0bOeP4nalZ7PVY+Wb
	 xnlDZ84DOVoeXaDcrsD8q4JTx4I4iQpH2sb7U93kOUBS+39L0lxeEzEUT9/2bxz5Tsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cL/Y4MMA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827EA606A697
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827EA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cL/Y4MMA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD7xel3096616
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=; b=WUK5P5y3RR+hjCfb
	4vxMjJx54gw9PjvWh1yNPZYzs+0D6n4FmdVxIpXSOPHT1zhhXtE8QEgm/ZENAAKa
	+euoYrB0PMyWPtvAlB83Xv3DNiPKCpxw2gDrYe6+DKys3qAqGiWZ7CR/xVSpxUcV
	+w8vgVRtPbT7UsgOxLITyloefapM/DF8cl+ZkjRzLmkOcR+kcGmVweWapP7YpfLP
	GNCtck8+jN4aGfsRRNqHJ07+4g1p2GCj1LshjzgUep8+jai7vrpoJci2q2jONJWO
	wf+UwwbzqIOD337NmY9/SI+MKVlWwkvda6dqSOhmZJXy1S3m9NqBv1TVhYjlEvxM
	TP2fag==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mtj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:05 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b155f4eb8eso135255367b3.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050085; x=1796654885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=cL/Y4MMAYBOJ5cREmLunBHN7Xh2eu/NgP70P66Vzi6metmZVXKSicRi7NhOC7GqH9J
         WDmz3k4MMhCP5C/vlYz6TLFTqyuO8dnsHOrywc4Al42dQAOgRh2g3R9TmkV9MImJZkm3
         F5JNZAbDrydP4y4ZwLg2gJF9y8f/VittTI2Tpkrw36jmJacECobuTla8p8Z1Jxy3vqsY
         oWskMYTH4HzOSkBmat5lQVIKrQDMwVyO8Fyashn9PPwGx1Xjfx/J8Si6brSfdkv662a3
         xILrvB/587pkmnIHq9z3U24nvMbbod4LCJJslK5pZFv/dl9Lccmgrzlpt0aHYpBwisnR
         tRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050085; x=1796654885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=txqxfrfHgtUxpFvtdlddUw4iLIEGmItwuAHRHRw5XqCN0Gts8Sekx4K8K7vAQGGm7r
         NRhHvIT2fPTmEzryuc7EXAIpujkj/rDO7KPt42HuNI5ncNNOQreKElIrr5W2TQ9galmA
         rs0Mjdi8P2NXYelz9A1rq8SQ4dATnD7xIMK04Z2Q683sWCIkwZwhCfzxYrgQ11TNfK5r
         ejmWYBf6jELpEFjwyOu1WTysn0y2V75BdBwoTnipFGK5jXbVJEerHVpwr7hpDC5KITmj
         6OYl8iXYOmDJJZeSiiXlGqZrm8ywab9pSOnJ3qYi8sR0ZWxfsi4koGMDT1mh+8lalqFX
         3vmg==
X-Forwarded-Encrypted: i=1; AL+hErFZcihE8fKISY7vv8lBnADa4HSqOVwmeoLxZA1f6w4+UExAF6nmcefUGuamTgylFt7jCGU/xphXLflG@vger.kernel.org
X-Gm-Message-State: APuU4Z/lKvhWEHDwkr93gv5UVjxrrTzlkixG65qu/P5uNcxPZ6Fh8M34
	yOhWNzG4ckgG3nC785ITsem7ZDeUmVG2c6xWv+Rv6VrD5ZhIcncQV3NRR6VHUDD0wVKXo1XbEId
	c/AfHIzldDb0N/tr0GZE9A4860kNEf+2ottzd8lyPaG4H033Yr2cKBrjxqj/4BiMs
X-Gm-Gg: AZFdTZesLzOd0A46K3Gpn+srECDY0TAjewcB8R+bvkD6DrISrNA3u0MG+ZV/ZwULHeH
	Mnn8BG+jFa9u5HgyN120YAtgj+j8vI8W/J+r2LSWBi0J+JxD3rHpaD+IoA0VIRhol4khXVy9mRs
	1xD/wbKDC8wBjtqq4YHhrkzmxag8GQGOuF3CcjYF6IyMspKKQVj0kkE+q7FJr++1w7BRTggPOwf
	4JsvCV2jClfzovUlCKP7WH8T2ym/TIfn4FCss4QzcR3AdgO3qxPIX09ZrKg5dyplMhTPL8kISxS
	2f2bvnHeGREL6lwd/nO7q+kCNcoXXkydkC+C3/dBzAFYcc7O5WXM9uhLUKyygCrgi8Ok60hSIPe
	K+4eoCEe7HDRC03iP7dutqTvCNCIEQgqdxEQcBbPWitjIkucioHrhW0LtMvdOfOLJjbkl9feHif
	kACkGtdu/HcPD7ADLG7XhL7mpc/k1prMfevM6gYC/oT0cjuG+aCdM7YUKrEp+axXE=
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408597b3.19.1796050084724;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408427b3.19.1796050084335;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:52 +0100
Subject: [PATCH v5 03/10] fwnode: define the property_get_names() operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-3-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1855;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlyXEW90tuaHwDARKd4JGB2+R0K81QD4UYSlZBasTXQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybmt24zafbfGBA9cyRmsI/g1eVnCV6d41N6
 Yqd3flNpIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w7OzEACbIoDIsBnEiu+KdJj4FEQyvJjau9b/BnkR/kSJSvTun8enPoADQuYVEeZPlmjQVTQoiog
 H53hujtn/6nrfPcvj1hVJSIhlHOU2pnEp0Tp/wwaS+ZHVMrDaXQ4k57oMwzlhf1MV9ROMjIukjG
 ZdD2+xV8A88edlKjo+acTAXIiypYrFkc67HH/0edo4EqARegpdQLOlmOLgoa3mNqvevm+kNDjts
 GMoCDHMGd/XHI4bXUhz99sAqTO9myHp7gb7Kc+iODtxQEkFQpIVO1+db0N6BhPsGAnuZttgvGFD
 ByWtXHnOrWkKPpnzcZRKUlai37UTSnxNgQPSTFh3Ncl+HPq+++pz7c+SMflyZ4JpoXSL1exuh06
 xvVuohtLub+Nx00hJ7uTdlvz1EQhO/xEeAoMA8KexGKsj4lKeSqXu7YFfSYc2kBWdoJrqvsPbHh
 Mq8NMVCcFA8CBr7rVVW3dCD7FLRMwXQNcWquP1j6g4Q5b4hUVOK1bOZmSbiEmFxjhVO1vFaIfYm
 bpKnLYNQHqndMtdqSg0RUp5jLlJRz/6ANI3E+oiTozniSNaZzkeqoTd87wqIBDMo1V4n5cVS2jL
 zHEPOIl4LyZGXc7eoE/5AdEv1jk2VTXtoS2QNaJw2Bl83rgBMy6wt4V1+WG9iYfBOetDJ24VXdu
 w58+LOeFT9XpwVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+Qqtw3tECqPD
 ZaRir3II0fYvEviIZn2Z/Uv0T4NUxM098XoZjfIAyF1kiLvfPu6Go2agLNK0NYIbxOdQM53F5mA
 GKxmm77vEokslSLcAaJLWelbXyUDK5M=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8ca5 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jHVjgif8OWDE08c-SeEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX/90tq+gu99H8
 i2Z3Gsw7PHpvlCpV1la5Hzw/06w9rqSstkEPGqDBbFRoflIHe9wGT9BfIsYogJQiD8INeimGeXR
 hZtg/oUxvRDqdHYpFswpp499a6C339SpUOsKtynBA9H6BX9bdCmUXiQ+vZqlygTlPUP+bQKJjgV
 IJaafUmXfzBN6R+oOZI/s1O2+HIbk8xRcIS+lqn4YWLDQtvKC1tEnKuauI5Fal35bAf+vivD4x0
 pHNJC9Nz+eJZN9IRtJRhwskFPH5fPveGv6UMufn3oOulkpfTq3HzRlwRuPNBVHvi3QbUkCsCmj4
 ZulbuH1br7TCAei0fFjsW+6UlPBMAwQDRscphR+SV4rpsF6sMBwz1x/4Y0US/ivI9k+Kw6eS8lW
 RsdBP9ivIVOMOU/aQdp8UUtuRIflpxqWFJ+OC6Ubb9yL8LYrwIJNj6swHLepC7CYwwdMMCMD0Ll
 6dFruqkOBVV91Z63FXg==
X-Proofpoint-GUID: zJvlMq9RNAyFZCU27Z4qjRpO0oulUC7O
X-Proofpoint-ORIG-GUID: zJvlMq9RNAyFZCU27Z4qjRpO0oulUC7O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Define a new fwnode operation allowing to retrieve the list of all
properties of given firmware node in a dynamically allocated array of
strings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index a9dcaf7e70765637a0c33af2ae0ac541e15752ad..2d7e0b9245d445d473c7317bd27058abe5750b40 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -125,6 +125,13 @@ struct fwnode_reference_args {
  *			     success, a negative error code otherwise.
  * @property_read_string_array: Read an array of string properties. Return zero
  *				on success, a negative error code otherwise.
+ * @property_get_names: Retrieve the list of all properties of this firmware
+ *			node. On success: returns the number of properties and
+ *			sets *props to an array of NULL-terminated strings that
+ *			must be freed by the user with kfree_strarray(). If
+ *			there are no properties, 0 is returned and the props
+ *			pointer is not changed. Returns negative error number on
+ *			failure.
  * @get_name: Return the name of an fwnode.
  * @get_name_prefix: Get a prefix for a node (for printing purposes).
  * @get_parent: Return the parent of an fwnode.
@@ -162,6 +169,8 @@ struct fwnode_operations {
 	(*property_read_string_array)(const struct fwnode_handle *fwnode_handle,
 				      const char *propname, const char **val,
 				      size_t nval);
+	int (*property_get_names)(const struct fwnode_handle *fwnode,
+				  char ***props);
 	const char *(*get_name)(const struct fwnode_handle *fwnode);
 	const char *(*get_name_prefix)(const struct fwnode_handle *fwnode);
 	struct fwnode_handle *(*get_parent)(const struct fwnode_handle *fwnode);

-- 
2.47.3

