Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875451;
	b=BK3DbKaBy3dTeKFDzQs2nsRFCmlhMe/Qu1dn8KguzjOmatMsOiECrpX504dFy0I53bb5
	 py0fytcWEh427ANnZgDLXAK6EWZ3HwroSjSEvST/Qr8t625hCA7JHG6tvqX4mDdb/tBhX
	 Xn/qq+8Ni2v+K9DGJb3Wd+ucPIGF6Bx6jbo2RZePN6IPW+LznXWWH0F6Jymy4kjzeIvyu
	 iAkrH9S0lF3u48pYew2nRkUHnaeeFzBrDbzTbe+/JQ2aepNaTjrQdO6Vq81EDKAyKRPP1
	 yludCyBgShJ9e4ndgAJB01sdgeRoNqW5hnS/B+FS51a4nYHW0pF6Otwkd1tAkIKWpow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875451;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=HHvGWycr0MJy0kvkGQa72tbBoUg574H7RYZSqpq/qck=;
	b=x3z5xGBL2b1Sffej463I5C4mZziJ18CwGIt1KxlwCJYc0aEP6wdplZ9ZbjDYFwYxaY+X
	 hkZdXHVV4ueh4EBst0jt76O9h7SAGQZGnRLOxKERNN3POlEhC3lbZWcaTLSfzsR9QPtro
	 iu33LJ+wq6zD68KyGzCCBx+jGEL1MdIo3O3vE/ogrsi8pXOZCzlIR42oK83H1A0wq6OZ/
	 ej3fWbWNB7hcH+BsckrMykTdfh5Q6ictePuNZZCievfm4erMpefgB100VkCZj2ZMgK9aL
	 Eb40m6SgUuqdaqbaXNOWeWWX4DvkweB6U9qH7NfkhfuYyXIK4pUPfREpCkV4oG/B2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=kCxKAKSv;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD43606A324
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD43606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=kCxKAKSv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=HHvGWycr0MJy0kvkGQa72tbBoUg574H7RYZSqpq/qck=;
	h=Date:From:To:Cc:Subject;
	b=kCxKAKSv7pVznCELJyKdfsSa/LziKb06/Zeqb4t97LInXrFMT7FHGV0UlSnIRIWyX
	 8WsRZ2uH7eHYhIwzst2OYVxAUmiJPVEw45+caVIUhObd7wd347D1tsuPMuo/GGPZAp
	 eYrzxKxUrywNXtbkAtQVKhjqv2U04g1ip5RceXfu9HEmHL+VkAZi8OkdvNIru6Nvsx
	 5LC2R2cUEm2mJZSl9XuihN78tzKL5uhr3fcj5RkKGoVOXxe0lAXbBtiucgynuag4cR
	 tTr+Eu4YAqYpiUG6tvi1GFvHEnrpdCAp/9kDFyVZP8i1X7bIhXFGkO2NmnojYr/jkG
	 DHe0rBN4Qdjog==
Original-Subject: Issue in man page fmod.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000020575.000000006B0AE271.0023280F; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page fmod.3
Message-ID: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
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

Issue:    I<x\\ -\\ n*y> → I<x>\\ -\\ I<n>*I<y>

"On success, these functions return the value I<x\\ -\\ n*y>, for some "
"integer I<n>, such that the returned value has the same sign as I<x> and a "
"magnitude less than the magnitude of I<y>."
