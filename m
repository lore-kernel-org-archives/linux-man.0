Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569287;
	b=UAAx3SGW4VkyBL5s9mcpeApUiquT/22J8IBhlhSe0qxKwqL5O/nDRKBGdPWgybETM/j5
	 kf1QkIlNqlNbPiULydjKyq+FurNKlfhHmo+Gr9vxnMMqFiUnJ6QLdLIaPNNiN/mJ2LKOp
	 ipkEKYTmlepGPb+ekcxJ58oCevNaKHNTNpW9ikv5WZq6LHOJJLuFUQAcK2NGK50fIAJQl
	 mdK96kYy+elHRdkkCSHsAGp4xK1v93uuCPgbZefos7YFHn6CEjyRAtgURKLJLhYUINlRE
	 XXUiThIByZzOTt4VkdWFzqh3heSLVlFZur00+lfE1sQ/8qW6m5pcmuEvKdTJJ1whP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CPvcHFDbo9NLdK79uuHoYpdXB3qByL9tiGKraHJ0WcU=;
	b=d7b5M8nMVFK4j8a0Dmi8tTKZ3RSmX5MliIilDiSWJ4b34XHAlqvEV4lMj7980DEfDtin
	 Z73fxT0SPT2E2KbIkz1BYJ/tCKw+bD8S/UX0R7+FCGcbOwg7MPZ2tbJM87YL8zgknVpGa
	 chG68QiHHLcNcZ/dMMVD5rYQV6n8+kE9Mt1kdOnBHF7k39+BcEdydD0FXJq5ueZjjbXQ9
	 rLbdc259IT4pBgjL1XfK84jUoJPpr3PkVL1Fi4l29iEYyzrTcC+GHfBZfhxWcApak3oF7
	 9ZNHQPSTN86JXJtXQN72ojS+TL8U3FoZG7d1e8/G/Rqsan+EUTHV2HwRlipytJvbGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7YfVLSS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF23E606A31F
	for <linux-man@vger.kernel.org>; Sun,  6 Dec 2026 15:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF23E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7YfVLSS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20555795e9.2
        for <linux-man@vger.kernel.org>; Sun, 06 Dec 2026 07:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569285; x=1797174085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPvcHFDbo9NLdK79uuHoYpdXB3qByL9tiGKraHJ0WcU=;
        b=N7YfVLSS5ciOo0Og4+PB+55wk94uhqFXdG8GWPOPVDwf0OmqmzIjou/H03qYBULwii
         1b0PXbUYY7Bw5ndFxjXMw8UoLMHfG0qf7sJy1g3HrTD6TUUwaTZeY6dH4aSeqA8tiXXL
         hg6Df5Jb54HLAfypWcfrI3CIJeQm3POOHPcGhzMVQSXsAcIwXE2QcXvcqmAs+4frP7VT
         UQlpzuF2i9KL0OM/rZ55r/LECPk6/F1ODjXuZsNsWRFQle81mSJB5KRrQPXMM+xvHyZ7
         nSHZyVfnK8yajRYR1q/FsnLHghit+cULSZipLaN3TJONqc5tH6dM/M1bFxXwSGQdRRWX
         gPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569285; x=1797174085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPvcHFDbo9NLdK79uuHoYpdXB3qByL9tiGKraHJ0WcU=;
        b=YRR0OAXyg9ZGdI+3eX0Dt53pPgpDnyzMnBn6EeuyxQwjGZmLqLRbuyXiBCTWp+atYk
         MungdOeRjluXQRR1gLOoNqI54qXITX2Z4qihZPOi+hGegQGOUc7JRvmL9Xua7inE/7GD
         p5bKhKJkOeruvh3kDBZKp3YPL+llyX9B5BAlWsFPjxB5TtPjHAARMdYWhh8IWyD8dZMC
         G8Eu05RSIMvbDVOisbkYedbkUy5Lsu3f2FWVLmi7wRzwRDBrQBEgey99uJdcPsEPscSZ
         0Enp+Kjy9hlSbJ5kcIwvlFBPQx4DrdFqvNtwwfOe5AsNsKSysN48so47sfIN0OSiwdtG
         sIIQ==
X-Gm-Message-State: APuU4Z8Fp76Tfs5ErQxe7QZrNhLPlfX1b+BOCzEPyzx5Yg8IXz+tgJ8A
	hulKg2A/sPKGaI6wR8IDzcO+P5ZuetVbJkqIHY1ZeJJX7caBPb1vKPVNNwkPhw==
X-Gm-Gg: AZFdTZfzJ+bDrqFsGRfk4XP/Nq0UZGpw/avxZR07mi/5pl0AMhG9u7HbzRy7baTdOR1
	LUDA+kNrDgSQioTa4d0qOXD5+lJEUYFHqkQRQikjupeeF9CLtAC1xye66pa2+O0bJEST3VubFDJ
	yFZctlo7/xyiXJzYdKbQ+YRObI3Sr8tMcU9E5+oBN3u2RED0fHwdM+kWahUNa/Ur8NLxCkusKk/
	QIs4vHJ476wh8rg1sdfBrD5b2cS7fC3kRBVjwKgV+kNZwE8Mg12KdM6AZ3PJ84YeBnqfYG/2k+C
	FL/M6D8BED5LjQZSAZGETOe6dxh4NIYGmlGd/orKaJyu446u/KZ+z2XR09PUtnSJDEyQqFvuCzT
	5vxadZGSCAKD73yB7diZFHbv0FtXN8hnKmU0tUjMaXHUm7S5GhVOokvqtvqIP5Mc1ZTu/gSkqoz
	smrvjVGNXYZwNUqyvZiSEpFIPeMUncfh8tGwNqTuc9Xe5Lr4Suwfvb0jfgTWVNPy0KuySRL3HxI
	THwIdj+XZVk/T87mgpBrUnPYgLDMJB2jgppV6AIWw6QGi2JDOqc+pc+eMtmr7gU4VC1qg7Qg8Eu
	GWtgaTbD8WICPuYEUVL+UP+SxOA+9ow3+NsnVrcXIUxvpBg1zE0p+ICpWg==
X-Received: by 2002:a05:600c:628b:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bbeb8dc4b0mr166823595e9.19.1796569284929;
        Sun, 06 Dec 2026 07:01:24 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm17725041f8f.22.2026.12.06.07.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:01:24 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH v1 1/2] man/man7/tcp.7: Fix the allowed range of TCP_SYNCNT
Date: Sun,  6 Dec 2026 16:01:10 +0100
Message-ID: <295a86837ca1327357a4264baba97b2237c44292.1796568595.git.michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796568595.git.michele.dionisio@gmail.com>
References: <cover.1796568595.git.michele.dionisio@gmail.com>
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

The kernel accepts only values from 1 to 127 for TCP_SYNCNT, and
fails with EINVAL otherwise: tcp_sock_set_syncnt() in
net/ipv4/tcp.c rejects "val < 1 || val > MAX_TCP_SYNCNT", and
MAX_TCP_SYNCNT is 127 in include/net/tcp.h.  The page said that the
value "cannot exceed 255", but setting any value in 128..255 fails
with EINVAL, as does 0.

MAX_TCP_SYNCNT is already 127 in the first commit of the kernel git
history (linux.git 1da177e4c3f4, "Linux-2.6.12-rc2").

Tested with a program that calls setsockopt(2) with TCP_SYNCNT on a
TCP socket: 1, 4, 126 and 127 succeed; 0, 128, 200, 255 and 256 fail
with EINVAL.

Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 man/man7/tcp.7 | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/man/man7/tcp.7 b/man/man7/tcp.7
index bfa9c5ecf098..00cf226402c6 100644
--- a/man/man7/tcp.7
+++ b/man/man7/tcp.7
@@ -1190,7 +1190,11 @@ .SS Socket options
 .\" Precisely: since Linux 2.3.18
 Set the number of SYN retransmits that TCP should send before
 aborting the attempt to connect.
-It cannot exceed 255.
+The value must be between 1 and 127;
+otherwise,
+.BR setsockopt (2)
+fails with the error
+.BR EINVAL .
 This option should not be used in code intended to be portable.
 .TP
 .BR TCP_SAVE_SYN " (since Linux 4.3)"
-- 
2.43.0

