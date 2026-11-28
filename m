Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875457;
	b=lsT7jnD9tCNhwKA6zKrXqOwreSW83ZcKquNtTOcY5+U/+SGyaG63MjweEnVLPtmVYEIW
	 k1qBpwPuSHE0A/k/JY3nB+9mnZyj0MaRZCROaxll2oinZ8dKary0TzDA5NyE+l+p/lsel
	 LJ4Gk1RNzmVDk+FUiXBF7ajyeUJBdaVFtt7t9YPTE+XA5e0M6lXgA/iRJW+VRI20nznKZ
	 bbwko9say9w46a6PJoJwvDfMfHcimxtCONnkM1o0mJVaMCdRqIe61YJRUd6bqhba6WIvV
	 D2USTZdWtSU9zyYin4B9kyMD4gz0atqfe+IR6bxTi6CDoK4Mr99DFXiGJTZgK5/7Wxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875457;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=QKgCBVWT0BeVn0OkgkH1f4ePUf1ayyT36PK3TeFi3W0=;
	b=O8XHLajFQ2pD7LnOJGf9yA7p6Wbxp6HrJUT90GB9Vw/2vlJOszJuL4Hd+6xjraLDXiQh
	 MshYVYsKH8uRxCjHv7rk8+28VyeHb0gEO3tNYbstBFct/eErLJrGVMoKwARROI5DmbUrl
	 1CpHmRPZU++uVuMyJQ+dOSrhS5prwqpIiXidZ0lILOcI1vVLxZ6wiLncAPBBwIUc/XtGx
	 d/CnRHsKMEocLkX+S1HFHxSauYtgskELAKBHVEEsXGx4BLQh8Q84lvS0p4rxQx5KXh1Yy
	 O87tOHMMIEGWYHN0KYe5sLtL3PSbMChAW2mwlWupSKF7LNjsFHueaOdppwNKAgLDVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XZBp3IZb;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46641606A326
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46641606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XZBp3IZb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=QKgCBVWT0BeVn0OkgkH1f4ePUf1ayyT36PK3TeFi3W0=;
	h=Date:From:To:Cc:Subject;
	b=XZBp3IZb1JhgB7izH7znsZF5YaGySM20WKRakqbeoqov4tvgEj5pKgQs3bC289mOZ
	 j+6GYeaT9u2R/jR+wN/rMRxyNUgRGF1TsLbFvurmUP2QixV/ijJU3A0dD2RapUP5DX
	 wltN5hIZ9EctT/ILSxnjbF61GxJiayKVwPHx2c7UxYyQ9yVk50oJYA5bAYrymxITC5
	 35ACE4ifcTVionc54Kq6k+9JtNA/DX5VK0Y2fhLUsdsFsXKnt3b8PYYjl5vkDpz/Jj
	 U4fIWTN4RpqnLC0XVjJIPBJEgxGhw6wZ0p5NsKFahUW5X6d1FbFHvFZeZxYVVgMJFs
	 MFp7YeVydptXw==
Original-Subject: Issue in man page proc_timer_stats.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021611.000000006B0AE274.00232A8A; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page proc_timer_stats.5
Message-ID: <awridGEMSXT-YaIb@meinfjell.helgefjelltest.de>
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

Issue:    Other pages don't use FROM and until → to - maybe align?

"I</proc/timer_stats> (from  Linux 2.6.21 until Linux 4.10)"
msgstr "I</proc/timer_stats> (von Linux 2.6.21 bis Linux 4.10)"
