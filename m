Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875455;
	b=2xmUPjuLxpWzqBlw+CVGgBgQD6zsFhLV96dANmCQF9lbdgirUAo1E8/i8VvR6O9bCcLE
	 mVa3NK/pNEUA18et6U0F8n+czNg4fcq2MmiG4yziy7z9o8EwYMK2IZLKinCloPxc1hwVb
	 v5fn5cvuJERqO4MSEUwemlooscffYvgtJE+z0rNSU7bxU8fg6IuFbjfAQpAomwwwV2mNm
	 wnSiqfrNiAHfkJ7QlNjeEdbOel3dFnCWxHkiEiud2QqI3ldJingyAnIBnrEn7twMeliJ1
	 PesPL6MNcWSbCTeWBoTYkO3IKVJ0j10LC+DMB7XaSglN2fCEOREI4UFRiocuQoooGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875455;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=DdSjDNJeoHHZR4sRcAQrLfFkgLg7mL+Nd8PkiVksZpg=;
	b=up1spVw+Arur0S5hFsWkesmmdc4a6STJfdb9UIhTeTPJMmIsjdu6jS53/eE/whsN+llQ
	 QOsNuppJsAFvLu9xiz3LuJ3H2Ww9Pe9xGMtcie6ysD1FV8T1unAiAVHT/OHvIUEkyOhOL
	 RjJfe41m452zv0bXfCabcM1+bVErV8+6WSksYj3txfmtEnajKMPpU8MW1z5DSwnJlPnlk
	 VRrpR18p6M02lCmWRJRNHrGEyNd97vJr32P24Kc8Okay4MAxv7iBjOx+JUtJOYNVRCUgi
	 tSStqfc8RuXkYPkBBvOMmyIIdrRy55duL2svFkwiBJi1tg/y9pDB4WrnQptvdtPHI5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=jfGq7ExE;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262A6606A335
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=jfGq7ExE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=DdSjDNJeoHHZR4sRcAQrLfFkgLg7mL+Nd8PkiVksZpg=;
	h=Date:From:To:Cc:Subject;
	b=jfGq7ExEo9al/YtN1Hz2zRwYcYUY90qszt+BAaOF3vVJlSsPj7IOJAEgJCPgGoBjF
	 yQrUnb12xt30GKPXIuAFZtm8GyaVjuWcWYU6CNMenb+gvRIPZk4atiKZf17pAid5QC
	 zqvH2ZYFGvVYEDD0ba5o6aKEjLOw5NrQ6U5KuRk6ZawdKnwwCRBjO7v8DV4cLT2Z76
	 7ogqScPy4XIA2HKzY59WJPnL0IGRTLsCxp34gnTPtp6TlADF8Sh1qVzcMJp1BkHsk3
	 b3A2dE/lnMab/4GbmxGg5EPegIEM4zzQLlA7HeW5eajNYp0JMHgf1NOUOHIhy02jrt
	 7Wq+1/5SgcYFw==
Original-Subject: Issue in man page printf.h.3head
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002151F.000000006B0AE274.002329F4; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page printf.h.3head
Message-ID: <awridEA3bQWcLu4g@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    register_printf_specifier() → I<register_printf_specifier>()

"register_printf_specifier()"
