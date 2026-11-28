Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875458;
	b=PUHf3sfElNV2ZiRyKxpWPgfP3jNzcYUCEDSTt6e/wyXALXUHJOk/eH7OTqEpDyArCAaX
	 pGHY6YVHFssJb6+idqugnAVHMFQfRe9NmzKk8KRTsWbILVTZJmmsEHyLybV4euqucgfzw
	 +rfZu92vGhgSDmpbu3SxFbAyo3npDy0ha/yhTZr0GUFOTvm2CZGwy22mASgR6dy7ENYFa
	 ZoE0d2THn56efxEQJWinmVS29bgmk0jcusWeRC8EiC5rolMEk1ytxnP/EAsJw3QPtATIh
	 i3kxwGQxDKeYaQuDRN1fPec9+aQQag0zTr7FBumKiJCG0ziPs8znh9PDihWSB8EjtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875458;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=4EG96rR07b3ylnE6rJ2TNOQxTrJNHI6GZAZhbS2jNJc=;
	b=JagH6LzqpI9Zehxc+X4F6HEVWvz6aJYOH2Ie1AWwtkaUz5QzAWnQdaKpAQi4LFFmpePS
	 l49wkhaG+OGqkOR2PYqSjmaH7QUV44z/S1zRIoitKRrc21b8S19Jr9WeT/COPQM3nrR7e
	 eJOeSGgDpm4yFU91YJfc5EXatJGa4OJO60JkEsQWo4XYcnBl69NSXpG7yMv4NVZpYUFoO
	 J4+u7Q82D65BQYpOoK0ujE8yl/Qli7v7grqd4sQSfD+xcN8ITxsdhpySBFLb64TvRZTJu
	 RUAMhRrqWDdmkExGxPZTxksrtDmbmcG6bcQens+4L5fnj3of/HRfbo4qAyLFVbVE4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=bcv5sFbx;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548EE606A32E
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548EE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=bcv5sFbx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=4EG96rR07b3ylnE6rJ2TNOQxTrJNHI6GZAZhbS2jNJc=;
	h=Date:From:To:Cc:Subject;
	b=bcv5sFbxmk2bmKGNNlPorApxCX9RzBTLW2x4cRh6BN6SVfL8DYP5NvFpEPqDjkYZe
	 qtSx8Vwa+5+6Z3VENDas+12sljWZBu+gnhwt0jjHo+m5eOkNW/l2EE3dXMRi85wqgG
	 HjeXItGpPznHfKRGgIPQAvdYN6DlHVGzcVLPPEi7xKHGtkJ7cA/tKsqREvVx6IByCp
	 /ogdl5QrkHodV/6qP9hwXYGJ8Or+n6V3Tz76/q4Khkv3fsS+Mpz7U5LtDwRGmVNsTV
	 CvtsM7B8U5Nd8JxYjGlE2YPWAtC0cDYQyReZwXIdiAlLn8oWljDNXTnp80YgeGN2Ws
	 ssr2kyJJAxYhw==
Original-Subject: Issue in man page adjtimex.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021653.000000006B0AE275.00232AD5; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page adjtimex.2
Message-ID: <awrideWW-GEZvJrL@meinfjell.helgefjelltest.de>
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

Issue:    The web page has no longer any contents but says: The information that was previously in this area is out of date.

"E<.UR http:\\://www.slac.stanford.edu/comp/unix/\\:package/\\:rtems/\\:src/"
"\\:ssrlApps/\\:ntpNanoclock/\\:api.htm> NTP \"Kernel Application Program "
"Interface\" E<.UE>"
