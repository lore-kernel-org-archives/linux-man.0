Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875453;
	b=gwp2Y7VkkhcTliXbyWfCDZznsxcA/PgymgG5XLmuVXAYh1qHrnJV9V4WuVgYbqz5Q5cx
	 D2OrwgF5LHWSW+nzL1Zx3qNKF+H/GZJ/5xIXWOsgSxPWPU+9NMj1oz2caEhO3vowZ0nGO
	 0BndhkDiX4K8ziL9uZ3/WZwqd0eD7spejaAtJ6ZhPKFthR/gpTR4GoK4JVL2khr/fn4kI
	 S2JgZRscK2f2So/FnupNVuqxrm2INw6t+Jdr+ZUTsylen183ukCyyFcCwtHxYE9aITAs0
	 Vxtj4joaKSNzVfYND31sX42Op6F1z3p6jD2MlyBQcVqO51BxLh+TGz4p5E4ExU7fufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875453;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=Eq+jeDJqhWGRyBkndaGsiS9Zo7xUsBpbviHVFWDSbo8=;
	b=g/t9pf8ZZRo02Cabc+YOwgIHT1TGHsbTiVxGcLx/IeUqqTQz9eS7WnkjwBka7kM0+jJy
	 oNwYfXNkOJANAcdHtHjBRxfRdxaLqW86TZLQPMpmvQwcouGEBKnganXZq8iJANimx3/bD
	 WMG8grWxnrGFGM2l/EFvTC2vsrEbb1c34og02QQ1pmXk12n3/QIYpQ+0Z2UB6qMPa0tlm
	 gbHdhy/AsE8smtRRWrZ1JX4cqWuZJOCRSvQedaCUnu/zwkwzeYj8xzvtQaVz7sx3XLv+U
	 3n4Cz0xZIUKH6vS2zEvFR83uhlwqpREsc1cEuBsnRPRJ2Nz9+QyHbKxIND2i8BQ1k9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=gHovKZ4v;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB261606A335
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB261606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=gHovKZ4v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=Eq+jeDJqhWGRyBkndaGsiS9Zo7xUsBpbviHVFWDSbo8=;
	h=Date:From:To:Cc:Subject;
	b=gHovKZ4vs0Ude4hxIpFFP1kkHQvYU6sFn7GpURczYDg1JQK8/0e+P5bljk1jZUmCk
	 pyUiXCf9nCwgHfgTbf0jw8ywgK6sUipqxSXA4cjzLKPA2/JXljfR6mzPplrJko+qED
	 4mrUcll32AJh+tBa3fwJISu8O2DBI2RH0+9DfwvigwVFG07Uq5avQYozMru4HP5w0k
	 aUMhMEn9vuKyeQRKJvsAeJtJ6z64OZ2If2lOn/Y1GE0mZ6ljnLETT2hUqOXJIpdALf
	 HSjz7F7OPf2qKnps85GHluOZQudbh21aGXlLrOl5xFpyG5bLvsQ0J6v839RoylSwCS
	 tFxwIVheRq/GA==
Original-Subject: Issue in man page io_destroy.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000209B9.000000006B0AE272.002328E0; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page io_destroy.3
Message-ID: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>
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

Issue:    In the synopsis the parameter is "ctx_idp", here the “p“ got missing.

"The B<io_destroy>()  system call will attempt to cancel all outstanding "
"asynchronous I/O operations against I<ctx_id>, will block on the completion "
"of all operations that could not be canceled, and will destroy the I<ctx_id>."
