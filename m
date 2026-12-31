Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698838;
	b=UII+VQ3eRNoc943aO80JwyRbnlRpjBa3F85iN3gfQ22XNfsTtuL6yc1CXRVU8xAGEh3K
	 MklEsQt8RcSZeq3IrODhuMXHDclqOHd4nQLrJwYZD1hofa10BOKr7q7TvLgz6c92It+Sh
	 Vp/lyZjW9mTt1T9p3ih4iRk5hAII82jjiPir1dhfcJDg3OWT6cymUx4d5VE2IU/kRQ0RU
	 BVp9udGtWNnz9aoXFgRH/vG98McemlHXwKHA4BnepW4Lf7WFJP3k7uJw91ZYnQncXY3+P
	 2xYrdWsP7JTJnrRFQ5Ah/TxJC7YlanAKu26Q2VtVddV+ATytkdGbzDAgKg/Zal7kQtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698838;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Bdk2vIlEMuyumtezg6FZpx4Mv/SMPEsuTHNowfxE+qM=;
	b=ELovB5efYUV+avQmTeSOGK/SprywCXXImkBRl56A8KWLZzQ8ZBBwi2vMtEHOxioM5Y5g
	 sZy3R7ECje+EPc5WPSeg7PeN+Qtfz1SX1OjYyYMRHN0rDWyTo222WefY+7KTijqIPsp53
	 h9ecvbDFhtuPBmOtaUQArGzADyDkEKE61JzPZZRu26OHh80Lvzvru8s2CHm7HC3sxWOpt
	 7Ngt/oKx3KSapMg/M4otFYmVj0HFAxXXlIoOWiOb5S1T96FggNK4godIP/N/RIObHgDtZ
	 x3/eE7gl7hA70neg1PJ51NaNU+zZKziNvRTZeP4AOAS/LUaB6TXGwFEnvAirFs6zaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCovOHIi;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55616606A683;
	Thu, 31 Dec 2026 06:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55616606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCovOHIi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798698837; x=1830234837;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Bdk2vIlEMuyumtezg6FZpx4Mv/SMPEsuTHNowfxE+qM=;
  b=BCovOHIibHspYwqtYWlGfslhijMYNixZHBgjC6tug+xRX7Uaq2kSsEwh
   zjEhU0DiSKv+ijJEp93L5OqtHx+2whFr5p4tU0DxGd9kJZru8qjDUYxUC
   P1Yq/Kjghor92fDj2wYlwwFgk5mz8uKmIJTtI416IHAorT2lKay+PWdw2
   qoPgTmpsZHeqU6VilT+Ea08kWeeQLV/X38Pur51H/QTbfdiBy+nIOsHxv
   LiwQ0Fgdk1E6wMMyA8nnhCid3pVA8dZ/+05ElZVqVG3++5ggqzmW7heTg
   l4lFz2AUzk7Stsm6txQhdHzZ8Y1w8E2c+jR1HvQae3pVGoHitwE55xVnO
   w==;
X-CSE-ConnectionGUID: 2AxvpUknSHubXVviK25z1A==
X-CSE-MsgGUID: IxAudwDaQCiJ80W1LZiXRw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7579478"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7579478"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:33:57 -0800
X-CSE-ConnectionGUID: JlLcLtSiQ+SrLZrH7nFaRQ==
X-CSE-MsgGUID: 5vHn3EB6SSCySKEYQazVkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21010833"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 30 Dec 2026 22:33:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj9jT-000000000JP-301N;
	Thu, 31 Dec 2026 06:33:51 +0000
Date: Thu, 31 Dec 2026 07:33:11 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik S <karthik.s@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin
 controller driver
Message-ID: <20261231072404.5g4B5tN9-lkp@intel.com>
References: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>

Hi Karthik,

kernel test robot noticed the following build errors:

[auto build test ERROR on next-20261229]
[also build test ERROR on linus/master]
[cannot apply to brgl/gpio/for-next v7.4 v7.4-rc7 v7.4-rc6 v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Karthik-S/dt-bindings-pinctrl-qcom-add-QCS615-LPASS-LPI-pin-controller/20261230-121719
base:   next-20261229
patch link:    https://lore.kernel.org/r/20261230064720.2583405-3-karthik.s%40oss.qualcomm.com
patch subject: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin controller driver
config: riscv-randconfig-r2310-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231072404.5g4B5tN9-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231072404.5g4B5tN9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231072404.5g4B5tN9-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:178:32: error: static declaration of 'lpi_pinctrl_pm_ops' follows non-static declaration
    static const struct dev_pm_ops lpi_pinctrl_pm_ops = {
                                   ^~~~~~~~~~~~~~~~~~
   In file included from drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:13:
   drivers/pinctrl/qcom/pinctrl-lpass-lpi.h:149:32: note: previous declaration of 'lpi_pinctrl_pm_ops' was here
    extern const struct dev_pm_ops lpi_pinctrl_pm_ops;
                                   ^~~~~~~~~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:62:12: warning: 'gpio31_pins' defined but not used [-Wunused-variable]
    static int gpio31_pins[] = { 31 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:61:12: warning: 'gpio30_pins' defined but not used [-Wunused-variable]
    static int gpio30_pins[] = { 30 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:60:12: warning: 'gpio25_pins' defined but not used [-Wunused-variable]
    static int gpio25_pins[] = { 25 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:59:12: warning: 'gpio24_pins' defined but not used [-Wunused-variable]
    static int gpio24_pins[] = { 24 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:58:12: warning: 'gpio23_pins' defined but not used [-Wunused-variable]
    static int gpio23_pins[] = { 23 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:57:12: warning: 'gpio22_pins' defined but not used [-Wunused-variable]
    static int gpio22_pins[] = { 22 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:56:12: warning: 'gpio21_pins' defined but not used [-Wunused-variable]
    static int gpio21_pins[] = { 21 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:55:12: warning: 'gpio20_pins' defined but not used [-Wunused-variable]
    static int gpio20_pins[] = { 20 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:54:12: warning: 'gpio18_pins' defined but not used [-Wunused-variable]
    static int gpio18_pins[] = { 18 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:53:12: warning: 'gpio17_pins' defined but not used [-Wunused-variable]
    static int gpio17_pins[] = { 17 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:52:12: warning: 'gpio16_pins' defined but not used [-Wunused-variable]
    static int gpio16_pins[] = { 16 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:51:12: warning: 'gpio15_pins' defined but not used [-Wunused-variable]
    static int gpio15_pins[] = { 15 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:50:12: warning: 'gpio14_pins' defined but not used [-Wunused-variable]
    static int gpio14_pins[] = { 14 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:49:12: warning: 'gpio13_pins' defined but not used [-Wunused-variable]
    static int gpio13_pins[] = { 13 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:48:12: warning: 'gpio12_pins' defined but not used [-Wunused-variable]
    static int gpio12_pins[] = { 12 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:47:12: warning: 'gpio7_pins' defined but not used [-Wunused-variable]
    static int gpio7_pins[] = { 7 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:46:12: warning: 'gpio6_pins' defined but not used [-Wunused-variable]
    static int gpio6_pins[] = { 6 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:45:12: warning: 'gpio5_pins' defined but not used [-Wunused-variable]
    static int gpio5_pins[] = { 5 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:44:12: warning: 'gpio4_pins' defined but not used [-Wunused-variable]
    static int gpio4_pins[] = { 4 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:43:12: warning: 'gpio3_pins' defined but not used [-Wunused-variable]
    static int gpio3_pins[] = { 3 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:42:12: warning: 'gpio2_pins' defined but not used [-Wunused-variable]
    static int gpio2_pins[] = { 2 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:41:12: warning: 'gpio1_pins' defined but not used [-Wunused-variable]
    static int gpio1_pins[] = { 1 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:40:12: warning: 'gpio0_pins' defined but not used [-Wunused-variable]
    static int gpio0_pins[] = { 0 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:39:12: warning: 'gpio29_pins' defined but not used [-Wunused-variable]
    static int gpio29_pins[] = { 29 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:38:12: warning: 'gpio28_pins' defined but not used [-Wunused-variable]
    static int gpio28_pins[] = { 28 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:37:12: warning: 'gpio27_pins' defined but not used [-Wunused-variable]
    static int gpio27_pins[] = { 27 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:36:12: warning: 'gpio26_pins' defined but not used [-Wunused-variable]
    static int gpio26_pins[] = { 26 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:35:12: warning: 'gpio19_pins' defined but not used [-Wunused-variable]
    static int gpio19_pins[] = { 19 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:34:12: warning: 'gpio11_pins' defined but not used [-Wunused-variable]
    static int gpio11_pins[] = { 11 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:33:12: warning: 'gpio10_pins' defined but not used [-Wunused-variable]
    static int gpio10_pins[] = { 10 };
               ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:32:12: warning: 'gpio9_pins' defined but not used [-Wunused-variable]
    static int gpio9_pins[] = { 9 };
               ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:31:12: warning: 'gpio8_pins' defined but not used [-Wunused-variable]
    static int gpio8_pins[] = { 8 };
               ^~~~~~~~~~


vim +/lpi_pinctrl_pm_ops +178 drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c

    30	
  > 31	static int gpio8_pins[] = { 8 };
  > 32	static int gpio9_pins[] = { 9 };
  > 33	static int gpio10_pins[] = { 10 };
  > 34	static int gpio11_pins[] = { 11 };
  > 35	static int gpio19_pins[] = { 19 };
  > 36	static int gpio26_pins[] = { 26 };
  > 37	static int gpio27_pins[] = { 27 };
  > 38	static int gpio28_pins[] = { 28 };
  > 39	static int gpio29_pins[] = { 29 };
  > 40	static int gpio0_pins[] = { 0 };
  > 41	static int gpio1_pins[] = { 1 };
  > 42	static int gpio2_pins[] = { 2 };
  > 43	static int gpio3_pins[] = { 3 };
  > 44	static int gpio4_pins[] = { 4 };
  > 45	static int gpio5_pins[] = { 5 };
  > 46	static int gpio6_pins[] = { 6 };
  > 47	static int gpio7_pins[] = { 7 };
  > 48	static int gpio12_pins[] = { 12 };
  > 49	static int gpio13_pins[] = { 13 };
  > 50	static int gpio14_pins[] = { 14 };
  > 51	static int gpio15_pins[] = { 15 };
  > 52	static int gpio16_pins[] = { 16 };
  > 53	static int gpio17_pins[] = { 17 };
  > 54	static int gpio18_pins[] = { 18 };
  > 55	static int gpio20_pins[] = { 20 };
  > 56	static int gpio21_pins[] = { 21 };
  > 57	static int gpio22_pins[] = { 22 };
  > 58	static int gpio23_pins[] = { 23 };
  > 59	static int gpio24_pins[] = { 24 };
  > 60	static int gpio25_pins[] = { 25 };
  > 61	static int gpio30_pins[] = { 30 };
  > 62	static int gpio31_pins[] = { 31 };
    63	
    64	static const struct pinctrl_pin_desc qcs615_lpi_pins[] = {
    65		PINCTRL_PIN(0,  "gpio0"),
    66		PINCTRL_PIN(1,  "gpio1"),
    67		PINCTRL_PIN(2,  "gpio2"),
    68		PINCTRL_PIN(3,  "gpio3"),
    69		PINCTRL_PIN(4,  "gpio4"),
    70		PINCTRL_PIN(5,  "gpio5"),
    71		PINCTRL_PIN(6,  "gpio6"),
    72		PINCTRL_PIN(7,  "gpio7"),
    73		PINCTRL_PIN(8,  "gpio8"),
    74		PINCTRL_PIN(9,  "gpio9"),
    75		PINCTRL_PIN(10, "gpio10"),
    76		PINCTRL_PIN(11, "gpio11"),
    77		PINCTRL_PIN(12, "gpio12"),
    78		PINCTRL_PIN(13, "gpio13"),
    79		PINCTRL_PIN(14, "gpio14"),
    80		PINCTRL_PIN(15, "gpio15"),
    81		PINCTRL_PIN(16, "gpio16"),
    82		PINCTRL_PIN(17, "gpio17"),
    83		PINCTRL_PIN(18, "gpio18"),
    84		PINCTRL_PIN(19, "gpio19"),
    85		PINCTRL_PIN(20, "gpio20"),
    86		PINCTRL_PIN(21, "gpio21"),
    87		PINCTRL_PIN(22, "gpio22"),
    88		PINCTRL_PIN(23, "gpio23"),
    89		PINCTRL_PIN(24, "gpio24"),
    90		PINCTRL_PIN(25, "gpio25"),
    91		PINCTRL_PIN(26, "gpio26"),
    92		PINCTRL_PIN(27, "gpio27"),
    93		PINCTRL_PIN(28, "gpio28"),
    94		PINCTRL_PIN(29, "gpio29"),
    95		PINCTRL_PIN(30, "gpio30"),
    96		PINCTRL_PIN(31, "gpio31"),
    97	};
    98	
    99	static const char * const i2s1_clk_groups[] = { "gpio8" };
   100	static const char * const i2s1_ws_groups[] = { "gpio9" };
   101	static const char * const i2s1_data_groups[] = { "gpio10", "gpio11" };
   102	static const char * const spkr_i2s_mclk_a_groups[] = { "gpio19" };
   103	static const char * const i2s2_clk_groups[] = { "gpio23" };
   104	static const char * const i2s2_ws_groups[] = { "gpio24" };
   105	static const char * const i2s2_data_groups[] = { "gpio25", "gpio26", "gpio27", "gpio28" };
   106	static const char * const dmic1_clk_groups[] = { "gpio26" };
   107	static const char * const dmic1_data_groups[] = { "gpio27" };
   108	static const char * const dmic2_clk_groups[] = { "gpio28" };
   109	static const char * const dmic2_data_groups[] = { "gpio29" };
   110	
   111	static const struct lpi_pingroup qcs615_groups[] = {
   112		LPI_PINGROUP(0,  LPI_NO_SLEW, _, _, _, _),
   113		LPI_PINGROUP(1,  LPI_NO_SLEW, _, _, _, _),
   114		LPI_PINGROUP(2,  LPI_NO_SLEW, _, _, _, _),
   115		LPI_PINGROUP(3,  LPI_NO_SLEW, _, _, _, _),
   116		LPI_PINGROUP(4,  LPI_NO_SLEW, _, _, _, _),
   117		LPI_PINGROUP(5,  LPI_NO_SLEW, _, _, _, _),
   118		LPI_PINGROUP(6,  LPI_NO_SLEW, _, _, _, _),
   119		LPI_PINGROUP(7,  LPI_NO_SLEW, _, _, _, _),
   120		LPI_PINGROUP(8,  LPI_NO_SLEW, _, _, i2s1_clk, _),
   121		LPI_PINGROUP(9,  LPI_NO_SLEW, _, _, i2s1_ws, _),
   122		LPI_PINGROUP(10, LPI_NO_SLEW, _, _, _, i2s1_data),
   123		LPI_PINGROUP(11, LPI_NO_SLEW, _, i2s1_data, _, _),
   124		LPI_PINGROUP(12, LPI_NO_SLEW, _, _, _, _),
   125		LPI_PINGROUP(13, LPI_NO_SLEW, _, _, _, _),
   126		LPI_PINGROUP(14, LPI_NO_SLEW, _, _, _, _),
   127		LPI_PINGROUP(15, LPI_NO_SLEW, _, _, _, _),
   128		LPI_PINGROUP(16, LPI_NO_SLEW, _, _, _, _),
   129		LPI_PINGROUP(17, LPI_NO_SLEW, _, _, _, _),
   130		LPI_PINGROUP(18, LPI_NO_SLEW, _, _, _, _),
   131		LPI_PINGROUP(19, LPI_NO_SLEW, spkr_i2s_mclk_a, _, _, _),
   132		LPI_PINGROUP(20, LPI_NO_SLEW, _, _, _, _),
   133		LPI_PINGROUP(21, LPI_NO_SLEW, _, _, _, _),
   134		LPI_PINGROUP(22, LPI_NO_SLEW, _, _, _, _),
   135		LPI_PINGROUP(23, LPI_NO_SLEW, _, _, i2s2_clk, _),
   136		LPI_PINGROUP(24, LPI_NO_SLEW, i2s2_ws, _, _, _),
   137		LPI_PINGROUP(25, LPI_NO_SLEW, i2s2_data, _, _, _),
   138		LPI_PINGROUP(26, LPI_NO_SLEW, dmic1_clk, i2s2_data, _, _),
   139		LPI_PINGROUP(27, LPI_NO_SLEW, dmic1_data, i2s2_data, _, _),
   140		LPI_PINGROUP(28, LPI_NO_SLEW, dmic2_clk, i2s2_data, _, _),
   141		LPI_PINGROUP(29, LPI_NO_SLEW, dmic2_data, _, _, _),
   142		LPI_PINGROUP(30, LPI_NO_SLEW, _, _, _, _),
   143		LPI_PINGROUP(31, LPI_NO_SLEW, _, _, _, _),
   144	};
   145	
   146	static const struct lpi_function qcs615_functions[] = {
   147		LPI_FUNCTION(i2s1_clk),
   148		LPI_FUNCTION(i2s1_ws),
   149		LPI_FUNCTION(i2s1_data),
   150		LPI_FUNCTION(spkr_i2s_mclk_a),
   151		LPI_FUNCTION(i2s2_clk),
   152		LPI_FUNCTION(i2s2_ws),
   153		LPI_FUNCTION(i2s2_data),
   154		LPI_FUNCTION(dmic1_clk),
   155		LPI_FUNCTION(dmic1_data),
   156		LPI_FUNCTION(dmic2_clk),
   157		LPI_FUNCTION(dmic2_data),
   158	};
   159	
   160	static const struct lpi_pinctrl_variant_data qcs615_lpi_data = {
   161		.pins = qcs615_lpi_pins,
   162		.npins = ARRAY_SIZE(qcs615_lpi_pins),
   163		.groups = qcs615_groups,
   164		.ngroups = ARRAY_SIZE(qcs615_groups),
   165		.functions = qcs615_functions,
   166		.nfunctions = ARRAY_SIZE(qcs615_functions),
   167	};
   168	
   169	static const struct of_device_id lpi_pinctrl_of_match[] = {
   170		{
   171			.compatible = "qcom,qcs615-lpass-lpi-pinctrl",
   172			.data = &qcs615_lpi_data,
   173		},
   174		{ }
   175	};
   176	MODULE_DEVICE_TABLE(of, lpi_pinctrl_of_match);
   177	
 > 178	static const struct dev_pm_ops lpi_pinctrl_pm_ops = {
   179		RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
   180	};
   181	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
