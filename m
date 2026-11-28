Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875460;
	b=JoCnlcawYsq3QIbSXWyix6wcRuNSniKJF1OxCDCbbxkoxnaP41e6Yi7UA7liiPvTIVzf
	 Xu7/D6IGE6kzksfmhWIHw2TT5ctGQNOaU6GoC28CKMDM+c+kFgRYaDYFR1aLJ2B+K8tGJ
	 jeQ3y5+ZiB6VgvT69mQOa3Zgf5uimSyHxjfGFBsWteMo9QlaLNa39yKXv2no/jMJUzUDU
	 KCiCn+MY6FBkTdVqO72JItOpe8rfBL07b5eMEx6GsmmvGjZXDUCHhmfKOPMWefVsKrEoj
	 qHmFDVOSO63NAzYuLmTke4DKBYAhphplZKcuj4xxH9Ov+HhkA/hOE8HmTb/Hc/o361g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875460;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=GcqI1CywfN2zQeNVNvd7IEPv7FJRMg3wqbPCG1GthsY=;
	b=HjOJBMlAPU9mJKNSwYkk1SeBtpnA7MRBa7bFMGmwaniJLsLYXN3OsK364hadRcHD3rhN
	 KEMj3p2u+CgWfNxjZh4WOs0VJ4C5ef/k44rdaDwsPpslyk21DWnA6ALpGXbDXw9cZYOPW
	 AGJAgIL5br5DyteRMjN+XtqjcgjAu+WTYkA1xJfUMLUZTzCcwYmMWmIah/1JB9W9gLTa2
	 V1kcCukJ0ox++tUlLkFgGrdRfZJvmlBhccT9H84C1sVPg1TuFb+eZtVxqkvSh0Uc5/neA
	 07B/QojbXNYpUAUnSBYnRXgD/IrolxG284oL/Y+yS4WM2MHCc8FSGQEHBt8KGuGC3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JicNNjA7;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938B0606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JicNNjA7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=GcqI1CywfN2zQeNVNvd7IEPv7FJRMg3wqbPCG1GthsY=;
	h=Date:From:To:Cc:Subject;
	b=JicNNjA75DW19QBT686wAdXlzHYfOndGNFmmXXR31IETs5qlXM/U0V63z+qXVLemS
	 FrS2d/2f2oBdyZcSpUopR6I0SfRlIXwvGXaBaRsqIbPQ9ZeMnFnvfkjTa4n2uyEN4S
	 iMUdeQthVuYEtK1UK1fVw0ObxvG00l1rgOosaOS1tTwjYrJHxOHyT0TYGzBNsoR0Db
	 ZCn34Vymx1qY5MRrBFEfcvy3kHnQ9gBSzSiu5wtH6Wc9HsOV3NU6irdFSW9X8px0p5
	 fp6ziu1ZB22ZvhiNdP/SC1CZVzjp4XFxj5x2PyH7XoIlQgTjkfoPSK1I1T940k1mKU
	 mFgIcjZ6Ys3Ag==
Original-Subject: Issue in man page PR_SET_TAGGED_ADDR_CTRL.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021712.000000006B0AE276.00232B84; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_TAGGED_ADDR_CTRL.2const
Message-ID: <awridhhQozpMyTyv@meinfjell.helgefjelltest.de>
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

Issue:    I<support> → I<mode> ?

"The level of support is selected by I<support>, which can be one of the "
"following:"
