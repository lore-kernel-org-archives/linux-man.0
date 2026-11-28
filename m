Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875453;
	b=EvWs5JIMXdjZrxcuvjirlmRigZUmUVs34JPSmsUSUJfLRhNBxmc418YP7w2Fug0emHxT
	 4vKQpX/nTQVU/KNcb/PyzjLdaGaSxZMFB7hvC2e9TlRRvOhWquyEhWrl8Ht2uk4FP87Tl
	 hFwJZMLGENrXEuHUI6CnoREBu0zpVz3fiIFkGGq4yJHRUFO8zG3nHjNo2APzZ1zGeyQa1
	 GqERb8cpHo+xwYK35SdOX6vZ329MoYRW7ywepcSnhM7PzGWKMxrmb2lHSN1ACH+ZFIxov
	 xeAWOH8lGFBtHlwnqemfdzaX1OCXx91Y4Ikfu3eUxBLu7IGaTKoVsNTlhoZw79TPa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875453;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=M407U5oNqzX7sbPe/EFv0pRVNgOrDsgwXYvG3zr2sVE=;
	b=fa6bKL2vX77k/eU20ZJ/ekAJDGIp+2F23F1cLj6AwOAEecBA0tqvN43TcvMB6pbwgnvw
	 TYEnWj2N0i6M8d13T8exjkJ0/XwLUD5hLLlCImT0EBUYVUH5XlHpwyLkUaGEp0rlLMaW/
	 RVWQObpCHFfwaXKRaGcLkmfgSanJhv9y/8Vko89hZ5cIm8DwC1KSHzNNpdf/5k2esup5v
	 PmE8wszjcxWDGM+GNvRa3rWdNLvHnNIbs1S5M7KF2lR8Hc5TGMUiGTOX6XGrLhBFqJEf8
	 cr62yTBBFV9gABMS5ev3U5nQ208rOriJU9kfUHA6FqChW98F/8yxCXkRwBGNOISncag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=huE1r2PI;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6C9606A339
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6C9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=huE1r2PI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=M407U5oNqzX7sbPe/EFv0pRVNgOrDsgwXYvG3zr2sVE=;
	h=Date:From:To:Cc:Subject;
	b=huE1r2PIILCAj0svPywq7sU+/xyniC1qIy40WmglT/1ZxglVWhY5qqBG2Cv+fyY07
	 lOJEkDRWGlS2j3q158KNhvtwLu6bcHLWNkwephQmJPX0rmNXnYvRQrKx8enJFVlIYk
	 V16S6NbKAdFjIz0UeczQ8ve2yOJSENaerp1RldAvsQcEsoARTDNNonqaYIcLyt10qT
	 ixFRygXW//l8CZAcjt1AM8Riquk1+4atjdni3Gy6XHcqMCacIOKBQgkAj5VtmAr6Se
	 5GgPyfGKgqwDgcRq0742Di2jL2cd5JCgKlm3hF2Ot+fEH34rP/DAKaFH5tf02FT0P5
	 K+MY5vGWQN84Q==
Original-Subject: Issue in man page ld.so.8
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000020B6E.000000006B0AE272.002328F9; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page ld.so.8
Message-ID: <awricqu4H39eAgV_@meinfjell.helgefjelltest.de>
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

Issue:    --list-tunables should start with a new paragraph

"Print system diagnostic information in a machine-readable format, such as "
"some internal loader variables, the auxiliary vector (see B<getauxval>(3)), "
"and the environment variables.  On some architectures, the command might "
"print additional information (like the cpu features used in GNU indirect "
"function selection on x86).  B<--list-tunables> (since glibc 2.33)  Print "
"the names and values of all tunables, along with the minimum and maximum "
"allowed values."
