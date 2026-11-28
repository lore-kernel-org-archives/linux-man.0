Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875456;
	b=M5ZXbGEzFhNl9Aw1leedBfel6IijaWzGlHA8xPB7zlzfeGXBwg4X0fKNmH4PcWxk7uCi
	 DIGtvQ3KCcfe4kMETUNE97wtLybRrg65NUFMr+YJD81hOr9C7l8B9x6x3HA2MvGbaFAdy
	 0/wBwJz9wXVgE/rhLlSFxqFVOcOGnuJkOVguiAJpbuo11p6U7V97qBmfnRfpNs2NGRKcH
	 xhHPdT3g3JQdOe7NjDtvO6Fdi/UwoWQSgfvTy7LwX/zVfKrK4N2QMeW0Jv7dNazH1fWnD
	 lIK3vDJLg6gqXKr6DZFTCdZWOvddngXZs1SWfBjOzH6hQcGmyfI/hAuhdmX3Qajz/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875456;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=y52zjVroVHk2vV/eGVGb+chsm90ZO0vGzHhedpCKKZU=;
	b=iWgwT1BpIRMLJMbIr35L/WErAYlfFyzgUhThj2/AZv/ihm0p4jKvGlhI0EnRx+9HsOZ9
	 aiAgt1IdeAJiMrjcfNk5QzMaCjK1HIshrlIB4VejmRrYLmC4aWD6yRc4r/aVcenkQflME
	 m7cgS5J0ddkRwOXk7UTJmHiHzuwNViljooxooqbmnzWKafFoTvszFB1uyS4oIYFs2GxmQ
	 gocBy9zjwdaEOF+UI1yfAyaFaUbgep6vFM+p7ipwcUG0ivSZWLL9/VY34jcDMlpT6twnc
	 D4AtUR4Xkoz99r6M7EBbQphvJBi13U70Q56xo+x2j4h5DyROTT0vsdgJnX7X7DV1RIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Hhv3nrjE;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B27606A32C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B27606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=Hhv3nrjE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=y52zjVroVHk2vV/eGVGb+chsm90ZO0vGzHhedpCKKZU=;
	h=Date:From:To:Cc:Subject;
	b=Hhv3nrjE3tC/ChOS2+eckSCJs0ym/0oBUlDQWpQ7sU0F3VrNY6tpmuSJOZ4UJ1wLv
	 dSXhObQR46qXtZEztFLxbeOcJN4LeQIyiujM377InyjByIYRuxRf5TRdtPQyvBTn2P
	 PTt306BJpVffs3qee7Jksel6NkqLkPDikdlbQo2G/BOhdJCSYBmFD4oxoQIZVYEGsl
	 SOUkviFhUZb5KUvSPNRBL9NOUKLVA658q+BoCc8Ew/I1XsPiGwNcUaIooV13k47OwA
	 ZWOjOK6N+UHcHBTI/OoXWNomCGme/XILGeG4cQYXDISA5H+cQybnAsc9qa+UcamslK
	 cuxNfvo7H39aA==
Original-Subject: Issue in man page printf.h.3head
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021548.000000006B0AE274.00232A0D; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page printf.h.3head
Message-ID: <awridFv9hpLSXPmu@meinfjell.helgefjelltest.de>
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

Issue:    register_printf_modifier() → I<register_printf_modifier>()

"register_printf_modifier()"
