Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875463;
	b=27qseOJBnmXD8lqN86Je39q86j/FgDqLbHBjfF/IwIyNUfHVbp1q1K4QK2OSUIyV376G
	 zufF2bY1k/4KBQeTqxeAl99je6LVgH9LdXFXvIDVjrPzPW1Cz+sX33EUZ9yJ/JMjsHk7n
	 V82O1nW7+YM+g9aRVkcP+0j3VBjI2xNttkoWqxBldhoTj8+OwPAccg95TLqUWq895KZ63
	 fKrJThlxPZvha/q+a8c0Cc6Dt+eF/ScnSW/ioUNrxrXElDJxJqzRD4Az7qmqqBEcL9hOs
	 MwpuBETxYOo2ke4CKl8TFVJ1TCm0hmN6lQGc9++sCG07FH8Px99hhxU3fD7dp9iC1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875463;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=90Zwm3E8xT+jfKiVzB+YBl/XaFykznPLZpyRHgQMphM=;
	b=eftgcnXnYgmLikU6TlkklQHuh8zZsp19swJF7vLIRlKOAOJOKk+o8PybwOtLdAzaiDnf
	 GT0fVQUac8h1aeYViRemO3WBCsMMYVo7z66e2fUTP4rGXgOP04h26SLJmQhQUhw0Zt7hv
	 UyBGsG9D8SaUeG3u5SG+GbxjqJZUE2mcHaaGwSX7q5BWUnEFf1pFs9Wh8p8WNEP6X4pHo
	 pwB64qEUqm8oJj0fIA+WkqmPquC2Dgr9TXezU1rJTfifOQ6aAp0hzrj+hEd2/MqP8s9vr
	 z20nFGuG2DgGQ7WqiL+srsZFqS0Ohkt5N8jIMHXQGfnPvXHavEP8H5v1HhzfoflhjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XMaR39EP;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D064606A335
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D064606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XMaR39EP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=90Zwm3E8xT+jfKiVzB+YBl/XaFykznPLZpyRHgQMphM=;
	h=Date:From:To:Cc:Subject;
	b=XMaR39EP1vVrCFqsCOwcmExQ+PvFKXF2eDH+yhoNjXaIDP0Mlvdul2EnqnaGqFnxf
	 hSQn7J3FH8MgSclyFoOUhXZK0vpYLcDkjojYkiZoXddLrUZvv4zODz1lywE/7Ez/EK
	 5MsW7Xh53GHESwYj7FPPvsMFNGQFGw2mlbqZwX9GzYHzlFKLy47tCt2HQ4Bz/gyj1D
	 HdBBXJDpE+8qxny/XVzxwfaNgENEn5vKWAPSVN3hTq0A78ngOoA/WH0mZbv0CuweRD
	 aayLmrv5asVcaiJ/JIC41pm0qUOtdoUv43I48M2SdAs0c3lUclfPWl19s3TMO3eczg
	 w8TBxkfcNJpOA==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000217EA.000000006B0AE277.00232C7E; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid8EHWnxm1L3B@meinfjell.helgefjelltest.de>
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

Issue:    The requested URL was not found on this server.

"Single UNIX Specification version 2.  Sometimes also referred to as "
"I<Issue\\ 5>.  This standard appeared in 1997.  Systems conforming to this "
"standard can be branded I<UNIX\\ 98>.  See also E<.UR http:\\://"
"www.unix.org\\:/version2/> E<.UE .)>"
