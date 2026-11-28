Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875462;
	b=FolEpi2LFkwHW3fG96grMc8shpvpP0x1+MQssRS/TLDR7NdjNCMjua8ZeJBeY62f90OI
	 lMydtznGl+8hh6vqMZ3ipoBb/N+6AQ2uJAqMHz5U8AFrr5LZtAdH7XAWm6IDnnwRXlLve
	 NwgN0ExhDz/MS7qsq4ozMIaES4PFTwTJ6NsOQlUXr0xmKyQ2KYSnuVuG5almZCXy9faL/
	 iksxu9vSRAF30kP3fHeMvAPclYgrQ77j+6fpzKfH1JoUi7+3uusXIIpepuVfTpkrumDOL
	 GL3+dXmjs20ht1Etzj+8a5ZjfynXBmHfWRwUu5Z7DJWyHoY4MLWk9fRy4ONp9DyhAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875462;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=+dimCeaOwcGs8p7LAvrnc7JSDKL+NslFhapbUgGJs8M=;
	b=TibdRa4byN4H7mDbMZvqsCqK2CTNups/KYGzu8L7Z7xykI3AgAaGASRAZH/326alHStg
	 O9ndxZp676je26zywk9K7NEXxUjhDWsIidV4eAlth+hOK1KcyjztE9R5JSSkjOzDBQG6q
	 pPWXdGE+J2Q+A58a751U2h7u6SOOxNGzpJaJ7Tql0p2WE5FgWXgaFvQUdn+DlmpLhgFvo
	 dvOchlO5ENkQXag5jizqsEW1wdBtB7A8kx7l8jACwkfPEXTSucKuARlAU9n64KY44nqDU
	 xX1WEJKWsD9AHA1wDcy0MCJRZRE4uTDKAbQ+opEoDJXnpMC2S8ox0rm1lScZsGeuRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Tjo7KAq8;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2FC606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Tjo7KAq8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=+dimCeaOwcGs8p7LAvrnc7JSDKL+NslFhapbUgGJs8M=;
	h=Date:From:To:Cc:Subject;
	b=Tjo7KAq8LtX5PRrm0do39FkO278GLLijxnO6emy7DrDalSxrsZIbECHOeyPTdrN73
	 LL3i+wT2xgSqF9SbBKQkM0HuY6Jrygoow6iuSD3Op0HVRnlwrv5iwtHk6TrxKiz0X/
	 oTUl7Tse5E0EtdZanNlmhFFnKjhLmJ5K38mu3Sw6TkC4DIwhnnGILWQat+IFGU6H9e
	 Cfz45F3GcZ4V6buvxIyJNEmo4lAay2545H34ItrzKWd0gWF9riwkrC7X8g0NUlwmdo
	 DCiA1sg/4ut2CqywtiD7pWMcpbHOMNJ4Oh9vyuFqvbBOCGKHvrh+IjYC3dUsl5NDsH
	 Dl2VgjNsPjG/A==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000217E0.000000006B0AE277.00232C4C; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid7oX0LiXuqjo@meinfjell.helgefjelltest.de>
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

Issue:    0-13-951294-2) → 0-13-951294-2).

"This was the successor to SVr3, released in 1989.  This version of System V "
"is described in the \"Programmer's Reference Manual: Operating System API "
"(Intel processors)\" (Prentice-Hall 1992, ISBN 0-13-951294-2)  This release "
"was formally described in the E<.UR https:\\://archive.org/\\:details/"
"\\:systemvinterface0001unse/> I<System V Interface Definition Third Edition> "
"(I<SVID 3>)  E<.UE ,> and is considered the definitive System V release."
