Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875464;
	b=1TD7splNa8mCw5vPyfbW1fTjFS8j9t1w6buBBHqM4veIx7NzgJ+qgKz4a0+QTmLOmRRm
	 KUFy/kZvNXKI/tXhzdJAv+sn88TwotPNtp8zbrpMsPcJepjdSwzXNtysqkHyDAcLfwh5s
	 ZBvE/rW5l7btO4OV5UYeEGduN3q/i6CCcumpp/lKEur7m9/tn4MbddPSDf/EJUlIR2Ff9
	 FxKDFw9dPu4Wi5DSUZaoC5l0gI9JK13mYmA7b1yNhGBiGheGHoqFfmPiyvZpbNyqG+qMk
	 mrPy9g36IyzGv2S+g/x+OBKgWhG80Iziikqe0RptCl/FXKRHKbAvOGNv5DB6VvUUaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875464;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=vZNsNpI+9mIRMpbqWllxx/v4gTVTrq23TaORyzihkWs=;
	b=v/fff6ARBYVynfpnLChKpqJALLzS732CYAJ2Ot5s18Qv8Y2eCxTUuQKLxx8CLed2Lll6
	 gNjB31mCzn3XqdtiK0Cycb/BzCE7KxqrnWV26aV03ZxSyvZ1D5TXK6UbUWL4B5EVDm4us
	 Uik0v8saA0S+0EksnWj8NUt2HfEss85GgTAfZRpmIDHBGsGznOJtJHUsDmX6dgj4iROIT
	 NCk28b1w0pv4KKYp/qfElb5MVRLX79NAIZxmQbGfM1mr3FwJT+kc1ef/j1WLA/za/oXeC
	 JXk1c7S2QO1wl21OUQgzI9ZjI0yxD6oWgc/YPr/ju7j/huXm7Th5oda0KyRELo71NHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=M4pgOhjz;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD22C606A323
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD22C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=M4pgOhjz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=vZNsNpI+9mIRMpbqWllxx/v4gTVTrq23TaORyzihkWs=;
	h=Date:From:To:Cc:Subject;
	b=M4pgOhjzXURD5T58mg4X2XhosaM/M5NzSDIq1jRq/5c2Vu+xTw7ArTar3dseInHsU
	 OIhHr1hBkldJKpfB9PQ3UreyuLZnX4B2pfVegWKOK+pkSqA0QNSiwBbVeyiOJPITpw
	 DdzL63S56eZBAvp1fBO8E+nQdFMe7h1bGlFgwHlnckATRRgJY2cHX3ZgsIDVgJitZF
	 VMQFuMNnZDv6wuYSnTShVTCNixFxcbgABYA8beWAHfHonJTTw/KJKcJKxVa/T3q4bk
	 a+OIime+ek94Np3nmX/6kdL0ed4C/zhjkU15uXl2ec8yol/IHpSimXse8Z83mQr5pK
	 aho0DEeklMVfg==
Original-Subject: Issue in man page attributes.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021831.000000006B0AE278.00232D03; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page attributes.7
Message-ID: <awrieG0tyzC8zzS9@meinfjell.helgefjelltest.de>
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

Issue 1:  The function → Functions marked with
Issue 2:  reads → read

"The function marked with I<hostid> as an MT-Safety issue reads from the "
"system-wide data structures that hold the \"host ID\" of the machine.  These "
"data structures cannot generally be modified atomically.  Since it is "
"expected that the \"host ID\" will not normally change, the function that "
"reads from it (B<gethostid>(3))  is regarded as safe, whereas the function "
"that modifies it (B<sethostid>(3))  is marked with I<const:hostid>, "
"indicating it may require special care if it is to be called.  In this "
"specific case, the special care amounts to system-wide (not merely intra-"
"process) coordination."
