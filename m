Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875459;
	b=5XKfhIPAPNSKqiBKrUU6n+M7Ac3aBK7bMEXpRAt5tuKU1xNvG5HG4p1VBeNqRuGb1ci4
	 Y6FeMl+8lhp3qL9BmIiI0xcixkRt92D3LY6hn0HMyj/3wLu6x9ZdQOmP9KkOsJGta+dGJ
	 FiIsVcDdHpuz2xOwgIiS9jnIhFRE+L13h7OHQM9fJrsav0wHm/uaLzo7DG6rSwpG1C0Cs
	 cL8e3ll9QXZAC/oTNF4WtqW5Y2kPG4KBer7IiCt0DY0BYDAitFFMcpXsLsKX/LFFGd5Tu
	 m8XO49FL+BKBSdSDwhUWUoau1SJIchsTg37XJMznlbG1c2WmnmrJK+wxoj/T6hoJd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875459;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=0hU6YGaovAirxzTKYNnuAG8S9JE/ax36zJD1E3Ulo8c=;
	b=VwjPkJrMWK6ASXQg2EFJ3SRmj+2rYOH8tOF8GyV2MKQGu9t5+5BWnn44Yzzjvyye7WSJ
	 AyXHOlbCj83DRsNsrOIKv/kpQmD205p1Uk5x5AOVLqwEblcvfZydO4Xu/Y9pF94C3cTOe
	 NUmMrcAJrSjUqz5WtW83TLU2ibcfl1TY7qnFHH0Xn3rn9p5XrBMEf2fYChNkU2ZHiZdpy
	 MP/CGfqrNvDHgYt1/InPz9pyWvj1TWGr5xjywJm/xIVl1SCl9FLoGQZR+y0ib3oj790iS
	 f6DGrs21kDzPdoQ0LwKSW2t+L3NKu7dZjXJ698pC0n85y+5d/z1WCiVPG8blXkoCvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=C2W5DQqE;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E46606A324
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E46606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=C2W5DQqE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=0hU6YGaovAirxzTKYNnuAG8S9JE/ax36zJD1E3Ulo8c=;
	h=Date:From:To:Cc:Subject;
	b=C2W5DQqETtJCn0mPHhB3wtLF6p4bkpl26LhL8SAMZXFx+wOQkcrV0FwDuqLf6Pr3p
	 E2w3Jtb9FNFT4zPKLEQ2D5zLVWDoLEfDDiCvcIEWuhSzGQmAWBH5ET+lMzkf0dYc3x
	 +BuNgsBmM1t5JciU0NjEUBKa/KH/Y8sBOt0DD0EmOdHgh2uYut90qd9AThFBDbYESk
	 azjLu10igCeqXu22m4BbUNvlXAA4Pa2T7oNn8+4957NWS6FXVB4ZJ9YMNeXvNZ2ICy
	 GFjoXyjAwZTyHAftHUZmCoIknTPmY16YCSGKrrmDc/42jsCwCfSowviYj6nkxYYRVS
	 htvhcN4Sj75Dw==
Original-Subject: Issue in man page PR_SET_SYSCALL_USER_DISPATCH.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000216E6.000000006B0AE276.00232B6B; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_SYSCALL_USER_DISPATCH.2const
Message-ID: <awridl_4YUoojAU6@meinfjell.helgefjelltest.de>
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

Issue 1:  Missing full stop
Issue 2:  kernel source file → kernel documentation file

"For more information, see the kernel source file I<Documentation/\\:admin-"
"guide/\\:syscall-user-dispatch.rst>"
