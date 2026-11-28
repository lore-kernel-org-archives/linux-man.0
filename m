Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875460;
	b=0vZT+DGQKx0fMblm5N4dW2ve1L2P+No7Epgm51orxW+6c51qNDzOW1417+b89sKJbDbk
	 QcUwXBueSyAKHs/rhbaxW0DzARCvXVOF7hhV4IJ+N0bO3YNLVmUcY6tD61xD07OOEJbgI
	 plE/wuvEtY/G4mNCLOc6filKYOZbCMVY4qp5p+mUU2cVTivJY0gkgCqn5ss4e8reIj0Fo
	 5eV+kYjdlvd4Y7eEroobTe9rlUhdQiH8KnAkqSMdJRIDfezI1G163jnVxPei2/Mchlgzu
	 N8dLafiPbEEzbK1e60LMVVBNDzIqmq0Zq06tEFUWePtcy9HynQEgyQDymRZ7S5eB2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875460;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=EJ4Hkg0/KnshNvGlTNWiu29Jzhpb/xmRCPdMhfB6/I8=;
	b=nNl87deKx8KTko+Q2I5xObad2dhZ6butdeDZDierqRfxcC9b5IYeuSnEarvfNz4ENLMZ
	 ASZqk/TnywfIzoKs8S7aYWf1cb7lwEx5yvlzCqcR69VEhmwJEUEElCxdgtC3Usdfyr+KA
	 ynVkIrD1LuMde+R7Z5xUAQXlkwQKZumHGG+6OtqUsNkQOXtH8i91l/lhJYqDSiruBtNCf
	 Ufe/1LtTRFshu1X5zo5yei1S2N1CL18XX1MeU3HgkuA3bl5i7HSVeR2KEflGMlUfzZT+I
	 PDiwPrCB9My3318tsj5AwlvK4fXcwmkVIddP1X1vo/uAvn9MdaXAAbEt/D/0eRhreOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=lhsyu+gr;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72892606A32E
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72892606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=lhsyu+gr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=EJ4Hkg0/KnshNvGlTNWiu29Jzhpb/xmRCPdMhfB6/I8=;
	h=Date:From:To:Cc:Subject;
	b=lhsyu+grWdBs3qaHYtW+hedaE3hE0fRvoCjvALY8y+JLrUp5jaHDBdUAM5PUMY764
	 fAaiAN8Ru6EhMYB5h/CLZJTCur5qxWW5ttzwWXEC58lq27nfYYn2cwY/qs+t9+9uZt
	 gnTwViSVn5G5AWSn6NoyZEH48top8X6XKT9l7Z/YcoWX/nTS+R/ZsVTDjoh/ws1LRr
	 iJn+LmdCE/p28unELp5sJ2Xido6DEJap9yMCjOSwNW86tZZkk2tdOYiXuxOYSsI5BQ
	 r1Wn4ShSEH2QZkd8Bq7yLq4nGZ5+pfN5sBH3eylgTlGf3ixfwr6iPWkXwc+/UUVkvs
	 JfFamt4XGgXMw==
Original-Subject: Issue in man page PR_SET_UNALIGN.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021713.000000006B0AE276.00232B9D; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <awridii6tcjqG4tb@meinfjell.helgefjelltest.de>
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

Issue:    I<arg2> → I<flag> ?

"Set unaligned access control bits to I<arg2>."

msgstr "Setzt die Steuerbits für nicht ausgerichteten Zugriff auf I<Arg2>."
