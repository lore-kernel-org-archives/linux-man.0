Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875456;
	b=LhSy0EROXI5q+BuskQVy/ZvvPdOBQcEit+yRB812jckHcqTkvByeUNq3xKvguws+dlfE
	 SLzkOLr7g3igFzI5f3DlIKG9iArZQP8pV9xnXSwb4TUrLOaEgxFwS/zt+mhSwoubUwfzv
	 SIBB3skR4V1eAdEzlSTokjReqKPRB0nD6WB7PXuOhruNSrZOBrO+x7MHQhbAGfJB2qqds
	 XLNIJj8DfGF/Kv/Vw9hp7FnqqPnMCfPB6BjTaEkNvvNtj5L7jEGL2K0sUabYNPluoimKb
	 QDb3aY5RtgwywXpyUG3H7EQ+UanKa4gd0KspHS1geyP/NYAqXulBbnAKLlfVjNI91UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875456;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=KdTXfz8Rqvk885lFo3F2r0RPrkJnATlh1MjleDpRJ7c=;
	b=qPbQFLiXkJIz/sxsVlmDaB4wPn1dWXs5lUXaXkbVaRYpzix0jzuTkSB2H5h0VeVdE9ZH
	 dgRiMBp5oB2trOMaNCC+1oTpq3Zn7Zvmd0GzMKJeMFA6jrRKhA5XZiQXX5NZtqhLHpRrS
	 dclcQPaxfFrbRK5pahTUd+e2QUofX+LWsQG9AZtLXEFmOsl3FHndlxoZBzdY3rg8pl48I
	 tt6KLSEXeZXa4z/h4xgOC8VWEXeywAV5kIe07feZInefxPXPAew7kVFtu3xoknMrwL8/Z
	 HOg2o9sF17C8pdcWMeaCNqXeu3apAfKvbPUweZUPllIul/3FeZ3RpelgB6cRn5KhtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ERJsV4my;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C9A606A32E
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C9A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ERJsV4my
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=KdTXfz8Rqvk885lFo3F2r0RPrkJnATlh1MjleDpRJ7c=;
	h=Date:From:To:Cc:Subject;
	b=ERJsV4myyv+G1Mak8whJA57TOJnMOe5CzTqVXrZRrXPuKsSCFRJndVuc9B6ArOZC4
	 isZICjPDCIm1vcHe+/oGarfRbwnjbdTGIkpBwHm72znDfrEZ1H+lZQAIZhunD/ccez
	 GW9T7vLbRURGF8tRvREssK3ATPLzUpPePb6yJ8BGH/vJx3rFIKlx1/JSe51NKhwsfC
	 nHOF4c8pHCGWBycFAxd0xyonnu6bFgmXAKRIkkUSIIKqBYEVIEWJqwRcXKmcfZvg/y
	 /wUsn6zR3eeOSVL+sN6jW/a8v7D1tXOQYeTYf9H2p3sBRD2bvj8eUqYsRQAE7B8VFY
	 pCAqutJ/6w3fA==
Original-Subject: Issue in man page printf.h.3head
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002156E.000000006B0AE274.00232A26; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page printf.h.3head
Message-ID: <awridPbVNlDH3IXo@meinfjell.helgefjelltest.de>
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

Issue:    register_printf_type() → I<register_printf_type>()

"register_printf_type()"
