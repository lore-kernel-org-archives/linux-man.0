Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875464;
	b=1nSyay23s6sB1+6doHhx8T4coGNt1smCaSpFn2+MRHuFA0YXwO90Xg6aMsMPDpDHfPLX
	 PWAWshj7kmM+0sWUadjIB0yISA/Hl5G3EWKUA0iGORue4OqwC659nbydC71sLsGA5oZOV
	 UKZLAV7dVvoMX9IuG7KOzJpAoFssr/kYyDOSGb5MhwMzTjUMP1e/iHnN7LZLuDYKLFxxJ
	 UnDm4KzaUZHf4e/3+myFqjNoD2XvtKA4S5bE2V/BaGifJtbFX7BZUZp+mY1W5UAbZe3Bv
	 O06A9Jd3vJwBlqZ139/J6u4u9rJql03Gls9IMJF6TlHmqK/LS7NGHBwi7XwooUzQnTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875464;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=3Gg4hCGtQyKJ8Yl1d6JcG9kuFComVuwEoXrrqmxHhbc=;
	b=wIXQREvjNs/RFg+Yjo67TBoc63Te6ON8C84ZAgh/aYvkln7SvyYk+CMGXD/FvWaUXSNn
	 jT/0/ejtfVR1pa6kwngn/qD8NPAT7nUNje5lTOUpXFWzwcvQMb6X28yzcxVllvuvdeqxD
	 pULoGlLtQzQ9rxhKzLqUfmwnXcAgUondnoyYEdTlD3hlQq1eNHVYlzwi451TtCBQoBOut
	 OXqk/aAOZ7+1/kqGrYMu2Jzvkgj44SwOscpVxRAl70DPzq7sBm/vq5EdrDX7UGiNjFJu6
	 sf1O7GeKiB3NMjzdQptdw33SqWWdTUNFWgupfk5YFgTlggZqENWK6/QsoidrIeD+ZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ZmkOpVVc;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6123606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6123606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ZmkOpVVc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=3Gg4hCGtQyKJ8Yl1d6JcG9kuFComVuwEoXrrqmxHhbc=;
	h=Date:From:To:Cc:Subject;
	b=ZmkOpVVcC2E/mWQqd8ueeQ2K9s357V7PyP2/mgc3nAYCZtJhjRhnnyZMQplWjbPe/
	 BPSb/HB9x2n5ojBZlWTKH2LsWiCrSFZ9+n5r0tBewanHIoSZvtKGq/7alBMCQMkoOY
	 wQtMh3FjLCkqn1DkLfpJ5cRg1Kwy2NBcLCGJ2gV29tqnr92HfijKYWvXdTRhlXFEtH
	 NoyMO0l0KK/qSuCBKG08dunrnZ9PGtpjMRryCB3nzrpD9mFoaUV5CwReY+YcFHgeCr
	 yRhIuDLelcbbhwUHn3zlQSsoklKczW75hDxVLQ5CY3HNd3LMvTNq8KYXr2bGSilqOT
	 H4+0R690f8Hzw==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021819.000000006B0AE277.00232CD1; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid5sxsLDUjECj@meinfjell.helgefjelltest.de>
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

Issue:    The referenced page does not discuss the LFS?

"The Large File Summit specification, completed in 1996.  This specification "
"defined mechanisms that allowed 32-bit systems to support the use of large "
"files (i.e., 64-bit file offsets).  See E<.UR https:\\://"
"www.opengroup.org\\:/platform\\:/lfs.html> E<.UE .>"
