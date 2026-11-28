Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875452;
	b=iBgN2gLPmwAGWDuf5mAfJyDBVfmX9Mz2mR5kbpYfMHQw7BUn7vttYJ+0fxQS756rZ/YC
	 QVzyrzBHRg1bRA3GnXCKFtEig1vY5ylzONhhhZ/MGsr54b37ddTl/d00O0bT8wXDpps9h
	 lo99MpQtiPtzhQJ08b6alw9mRj+3G9yNaFB0GsBo6m+YYzkiM59F4XuXJu6aqhrkIvWkJ
	 2635vK68qIzj9GaaXSPnRfOjpktiENAJvCUHykWX69du9kFq6UUojcQ0nr+98pF0ssRrm
	 uqwbgxScMN9Kdy3Mu3HYYK0hpdejDCnBqb/FuQryH6P9j4gURUa5VWdEP3+oTXzSmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875452;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=0PYYOcTOaAB2tKTIOPEOCpAw8o9vDUiaSeQ1ao/3ctg=;
	b=grCq8B2iA6FofVD/W3IoVG/DDMt+TlAgBugFQWip+Acq1QsQDTPhIeLAkC+ZDLfRSjzC
	 AI+Jd31wjzdknB40bJOOlJzM2undbw9nTyLgkhUDn9yMTKgiuCcEKNWlSxpMApRUWsq2y
	 /EReQJWXTwgv96zXQWykcd37T7jyDSz8oCluiPgdS6mVB+RPcC+hV17lQKVtE9vushhG+
	 pNXlP3RyE5IGn5p0H26BmIe5U3nuaYfiIgwYA7+mcaPDtRKlfju1ILyGOETjghZ/a4eCa
	 wcOZs0STjYRUzL4TqmdOmFZ5EIkbklePweskC+3s3eQ9SKsPCYsFk0qAawb4YlkU6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Mp1gU6kv;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCC3606A335
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCC3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Mp1gU6kv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=0PYYOcTOaAB2tKTIOPEOCpAw8o9vDUiaSeQ1ao/3ctg=;
	h=Date:From:To:Cc:Subject;
	b=Mp1gU6kvE9iAd5rGFdFcr8+k0Vv/wTdLrTx4RPQWpy2ncIVIeVOR/6+OExDksqQYD
	 CUehbVtvO7G9snGunSQceMlPEGoSlS5FMDE6TsdRdsD6Dp7qYDMUGGvpohfTrwAwT0
	 5EQccnRi2HRORpxDNsDPXaUJzPwsVJOaM2YDXY4/CuxiLJuUEV8f0MTfjZznbiU/cE
	 fs3RyJyOafqtXu5K7+LKhL8BYqWARJ3siMc/LGFTPiiR62ph34IkI03jYWRJL13BvH
	 X6K68rYz7FPJM/W1I6hbYDOkJys3BclN4hKipL6z+yF5yPcBgE7rRLHUvX2G0BohKh
	 7yuftJexTcu/Q==
Original-Subject: Issue in man page ioctl_fat.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000020771.000000006B0AE272.00232895; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page ioctl_fat.2
Message-ID: <awricuT_Wyto4DQf@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    Colon at the end instead of fullstop?

"The B<ioctl>(2)  system call can be used to read and write metadata of FAT "
"filesystems that are not accessible using other system calls.  The following "
"I<op> values are available."
