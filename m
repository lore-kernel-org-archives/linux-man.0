Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875452;
	b=zI8oTiTQLbD7EeOm0KFB7MlZ/RGrD5p2fKdjYHJyfh0LrkszJZtSnOTko0h9UkhvbPdc
	 xflQAWdFpquHv0WSy24qVwGljOupu+yZLD4UnuxgnrfLHnjnPscXZnXh9J+x2o+BwKMOi
	 xPL5/+yyFjq5R3cSb9mvPau23qxk7cMpF9AIXlTGNmIdzmqkpZa+X/y8PGwZxgUGkcG00
	 fiuNqi17XpsDVa7auJAtuluawiZlSmwO2XswFXPMEGjfPfX1zI+UWrQLSMWTsE2AidKR4
	 C0At8w2Gtmvu1wiEHaM4MEeT3R7NZsQzC2teyz7SLjf3Q3UeVghXQ2JXgeGMhF+cTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875452;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=UEukLWL6e4eqHHsayEGSWm23j7y6mEEO4NJh57jEPNY=;
	b=2DugMQfAI1s0d/9m03/QAFlGwl7JG+62l5/5Gxhj4ctt9Cib7osuE2y1i3IO9rJlu4US
	 ohezlLiryNsGeYNUqjSIO7L3TzoWkksCcxhOpu+2lOVqlJMT3lrBUKnG/RQExBriUS1FO
	 0W02DvELQ/tK5qP6Bv8435NlBYZo6GRD84ihFz0ARgTJme5lTa03s1ssmmCtasImhAfnb
	 G7VjUNDJcRitwzCayMuxdfjriyVx10QV5BoRWkdHNF+VY2eacBjlHTPulW7OCXN9Eni1p
	 nYJVLsQI4dn9+xKRQpeDmZK4skp7S+GDvQd+i+1ydHMiGXJbI8Y5H9/yKfIMMbieddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JhY9y4RZ;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8C3606A31C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8C3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JhY9y4RZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=UEukLWL6e4eqHHsayEGSWm23j7y6mEEO4NJh57jEPNY=;
	h=Date:From:To:Cc:Subject;
	b=JhY9y4RZK7JYR6flPYj26U5ElOYfftiKmqRGs5gu43t5CluRG2t7vbDei8ccAUUHS
	 UTU2hSLYwYN9oqYFGvhynYx1fLggobjH6pY9I0/iCtue+kxQmGVqgbX83e6Yb3jPau
	 RCyWXzi67z3zaGVNnnetvaBfOMXOBCzS2Jv0VA/Z4UaNzgi9DQ1RSr8k2uaYlbAsYs
	 C8JgWsGMCs+b6eII6/xRiom4PAMYxiAvIXTJNFXx02lMU9fFWWi3Jf9w3gLN9m7JSV
	 bqF0M9X8gpvSkxughoHt2XZLX9l1m6wpzPBdp0Qp19YMa0rPazB1SnMv7ffd5cZGge
	 Ij5dt5Q/4G+3A==
Original-Subject: Issue in man page ioctl.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002074D.000000006B0AE272.0023287C; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page ioctl.2
Message-ID: <awricgySZlF2xZal@meinfjell.helgefjelltest.de>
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

Issue:    What is fildes?

"B<ioctl(int >I<fildes>B<, int >I<op>B<, struct sgttyb *>I<argp>B<);>\n"
