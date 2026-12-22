Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.249.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956837;
	b=4Xx8FEpocDoHrRrDgFKetoOvcYs7GSr6rNhdjqPt6a1wcY+9v9GPCvVxnXUDR+e2GRTZ
	 9+rIKgLZufoS9LygtdQ8G5yRytJBSD7YmYjS+ShLxKrRvsLMHH6ljU7OA9sAVCY7xw0PD
	 xiquk8twAQ+3gNXB6DeTi+Uee7PARUQubcKX+pngG/S8uidQPhahmnQTQG4MYnupnClLa
	 EbuIAjXsNSwQPPvpVmnLI8FZv5sUNMdb338A6daDxeW4giAFOzvNzs5cWCgj2ba3jdOsf
	 gv8ReJ7/S7PMsTyOyD4tQRDPv+BU6Jz/hUfGdFzToGRqe9v6hz8edmkQoXcK77tu1Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956837;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=E9o+q7XMHavJXN91XRQW3wmgBxEAcmWlMtUXqzOwReg=;
	b=UZ1GjzEWXTDNZiaa8AD6acuCgi2jcN2plpAeb0TiGC7jsrH2zHgImsGNENySjpdyDDQf
	 J5v2IY4NOZz75cBRwVxQqsq2YBAZdfYdka2k3L5mbxLsVvOKmNZTIJ9jNDgEcBOqfmJYG
	 oKr5rQMZDHIomzwfzXzoefHSc0XWSpiKMiUKmPMwrUP2+JKfiD6ZI20ngLxN+SyRZN52I
	 imdG4qpM39l5XCajjLCEj3TE8zZwogsklThsH1LBNCH/86l91lDnVjNJAw0Hc9FVyzXrN
	 RVhSzPXLlzdxiMzR9I0cL/LGjo3XRachtxgOB2n1uLjvadcVypajSAfvjmAIYl9d4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buffet.re;
	spf=pass smtp.mailfrom=buffet.re;
	dkim=pass header.d=buffet.re header.i=@buffet.re header.a=rsa-sha256 header.s=ovhemp1250268-selector1 header.b=CNIpjdsu;
	arc=none smtp.remote-ip=178.33.249.212
Received: from 4.mo565.mail-out.ovh.net (4.mo565.mail-out.ovh.net [178.33.249.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD2A606A684
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 16:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD2A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buffet.re
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buffet.re
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buffet.re header.i=@buffet.re header.a=rsa-sha256 header.s=ovhemp1250268-selector1 header.b=CNIpjdsu
Received: from director3.derp.mail-out.ovh.net (director3.derp.mail-out.ovh.net [79.137.60.223])
	by mo565.mail-out.ovh.net (Postfix) with ESMTPS id 4jv0rh3ybPz5y8n;
	Tue, 22 Dec 2026 16:27:00 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net (director3.derp.mail-out.ovh.net. [127.0.0.1])
        by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <mic@digikod.net>; Tue, 22 Dec 2026 16:27:00 +0000 (UTC)
Received: from DAG5EX1.emp3.local (unknown [10.111.182.185])
	by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jv0rh0VC0z1y2G;
	Tue, 22 Dec 2026 16:27:00 +0000 (UTC)
Received: from localhost.localdomain (88.142.38.18) by DAG5EX1.emp3.local
 (172.16.2.51) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 17:26:59 +0100
From: Matthieu Buffet <matthieu@buffet.re>
To: Alejandro Colomar <alx@kernel.org>
CC: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, "G . Branden
 Robinson" <g.branden.robinson@gmail.com>, =?UTF-8?q?G=C3=BCnther=20Noack?=
	<gnoack3000@gmail.com>, <linux-man@vger.kernel.org>, Matthieu Buffet
	<matthieu@buffet.re>
Subject: [PATCH] man/man7/landlock.7: Clarify AF_UNSPEC sendmsg wording
Date: Tue, 22 Dec 2026 17:26:43 +0100
Message-ID: <20261222162643.46648-1-matthieu@buffet.re>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayRbhN8AbcPPPXpH@devuan>
References: <ayRbhN8AbcPPPXpH@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS7.emp3.local (172.16.1.7) To DAG5EX1.emp3.local
 (172.16.2.51)
DKIM-Signature: v=1; a=rsa-sha256; d=buffet.re; s=ovhemp1250268-selector1;
 c=relaxed/relaxed; t=1797956819; h=from:to:subject:date;
 bh=E9o+q7XMHavJXN91XRQW3wmgBxEAcmWlMtUXqzOwReg=;
 b=CNIpjdsuiYu8aYWD7lnVS6VkWHMq2fKo6WzbQjaCD8Do/7GKBNkbm/y8NqEEzBx1JdKVEZ+O+XpNtONsdLmZ53tPetGuhyFImTDjN3OmQ1nRpukLQLneW6SnfZkW6KzERn1OZIV0cMaIuFu4IhGn8OoK8h8aSFelVhryK7mmY4R5vr0qZ+kl+LfpUeafbFhrktABnmJhFYPTQrKc69EdcNrX5uyteXbaV3gXFvegQGQBEmbaFySZxY5X9BQwRpksnwPeFcv4G4XTF9A6VxY2FnxcApY6UMIFG9xqcxMG1mfcU9Ipjl09RwsfwM+WUKGEFBGMaeS9NCCciAYCikXhUw==
x-ovh-tracer-id: 11877118121235800598
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEeMabV9ykT2DAnq+dqUnhmp+EXZrcKL6P6Fu/e/0Atqf0QLc3+p6+PFrxB5T7ZPSIrJpZPcEfNCBfAcrZ8uZwXhjlEPNe1t61TThP28yuph7WtX8BS1CUTm0ogMXVUjtCNnlx0yLgKrU3GK/joYkyecI15UniC/lokJ01zJfUAR0hsdP1rnB8FJx++TT+1ohhE/95qKEOtgDI2EdqbThcV2DBlMDqWeRADUhTP4SFpqAG5v2bJEJ2LXCuv0xLD275lBomk2XG5eXOofElP7ojVgmTvlSkKQQWY4QE0JQNzRpIa6EFQKAotcUMr9zmUzijPcFASiNYWCYy42MZweW3UM1As6//MBb2D0bu5b+53fPx64TtzdfKat6Q/93dsFlI8zx1XLVoWi7u6dWdOaKLSizFSYSgTwZz8uwP7INk+LhJXToRsKzy40wakYvJRBAFVyhdxQjViqOoHQ9u8PKbD5EFFzMrkW/nNqUB5tPlfMiDOEV45o24zC3CO/Hs8raO1BVim0nS4zLkL9cw5jowJNL6tmY/cEdb4qO7hd8fymVCHpe05QHzzeqnpWhMnelPaT5ScKwoX44mCcq2NLVDiKn2CYX5glxA3HEMUsCnjHexqMAil/NQGiAkvKs3gf21CQpvuKXBuEGGSwkmPuGO9+rh1vBR2GarA+j4X7l9zDw

"sending datagrams" can be interpreted as connect()-ing then using
send(). But this paragraph on AF_UNSPEC is only meant to be about
sendto(), sendmsg(), sendmmsg(), and IORING_OP_SENDMSG. The connect()
syscall does not accept AF_UNSPEC at all. Make this distinction clearer.

Signed-off-by: Matthieu Buffet <matthieu@buffet.re>
---
Hi Alex,

Indeed, I see now how that could be read as being about connect(). I
wanted to avoid listing all functions explicitly, hopefully this fix
is clearer.

Have a nice day,

 man/man7/landlock.7 | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/man/man7/landlock.7 b/man/man7/landlock.7
index 394e8e725f2a..0899edce8276 100644
--- a/man/man7/landlock.7
+++ b/man/man7/landlock.7
@@ -335,13 +335,17 @@ and as such is always allowed.
 If
 .B LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
 is handled,
-sending datagrams to explicit addresses of the
+passing an explicit destination address of the
 .B AF_UNSPEC
-family on IPv6 UDP sockets
+family to a datagram-sending call such as
+.BR sendto (2)
+or
+.BR sendmsg (2)
+on an IPv6 UDP socket
 is not supported
 and always results in a denial,
-as if the policy rejected it:
-use a NULL address instead to get the same semantics
+as if the policy rejected it.
+Use a NULL address instead to get the same semantics
 inside and outside a Landlock domain.
 Other uses of the
 .B AF_UNSPEC

base-commit: 92c460cd6894da7a28f6ca83234190290d2a3716
-- 
2.47.3

