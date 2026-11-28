Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875463;
	b=BSRkUZ1ltIntHD0P3oSBdBerxFq7e7AIMFwLX8ztc4lHB4CJpilPn6b3dm2ll6dALE0w
	 21K6OUCYao2MKUYU1JbH0/ZgTfDGqNldM5var+UIR3DPUo99heML3vsKiR1tz3/8J7ADL
	 CvEd+fVTA2jyymBQI7TNf0RIglIeZWHF/NTV5IN1QsfTM+JY89bM8ruKvUB5wHo8gwT81
	 AsmblQxCHsy4IasT7v27pAFNOpTofyYpXmGWEL4PV1d9QJKj+5lpAC0/utWiKWUIaAEKU
	 Xt5Mfqb3IYZ/y+Uz43htihqTEkln+cHSpV5ISCmq+P2N1e90dVJBq9FRitvP3zisYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875463;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=pENrBIX0EEXa1zo/auC+klriDs38WO4hXRLy471rkW8=;
	b=eAWi0uq85JV80McuxsJkTPcuU7OgZi/7/WKl+fA9qKm74whO32/OnqkGlkOuL7QpFL/e
	 Bn7uLtz9QyurHhR5BkXMBYWZkJXLIwM/PABElUD3ezAqEKG8kOEDsLD2mKFoxlBwkCEhI
	 ShtcxIGa5VSx18n2Yia5I0vIJPhdFV1gT2Rfzoohtifac7vjmoeMW9UQWydlZOCrYY0oV
	 beVtWQbqmrjBJy0nRi84ifbIM0g3HU4MEPdSocuNNADC8BRRu8XpvaH7W50TQ3C2+ktXx
	 deC8TFQQ5PHZQ7GoUFL/+V/mbAQ0o6oVNjEHFsqUIzyQsZpa3P4ULH2KhRWdigrFyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=hGiteWfc;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5A6606A31C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5A6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=hGiteWfc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=pENrBIX0EEXa1zo/auC+klriDs38WO4hXRLy471rkW8=;
	h=Date:From:To:Cc:Subject;
	b=hGiteWfcWsL2AfzTigVY3RTfC/lfPvwFEAVvdCJCbRAA25//e25E+QlSRz1socIG0
	 7p4Edj+w2a39k/mEsZgFrws2ib96WaVBiPoxti7V5L8xOMLwN5lwaWPVSwM7mTQTMP
	 pos6UV3eKxfkv6VFa6dEQ0/6fqF+53RGZyDHCuBTGsc/EY29Qqst8vb5wKUyY+uv4O
	 0u90l/TzpJZKNozUvH2BMZPqKb0LSDbz2897z9gKrxyB53CTpZSsYuxnnka7CM3zlc
	 49fx1xZC53GHEXcsStxbjnkrOx56r/3lkn9bCLK4YpX7QJ4xi/S9mexA9T8xOE3ypR
	 uLjNuxla7hjQQ==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002180D.000000006B0AE277.00232CB0; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid2xFi8bP0s-Q@meinfjell.helgefjelltest.de>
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

Issue:    For the first URL: The requested URL was not found on this server.

"Work on the next revision of POSIX.1/SUS was completed and ratified in "
"2008.  The standard is available online at E<.UR http:\\://www.unix.org\\:/"
"version4/> E<.UE ,> and also E<.UR https:\\://pubs.opengroup.org/"
"\\:onlinepubs/\\:9699919799.2008edition/> here E<.UE .>"
