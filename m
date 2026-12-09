Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858276;
	b=qPLGAuoI3Jmb5EHOMOstXAf0BXDaHX3XkEHl7KhybkTNHK1/ytDj8ueLiCC4a3KsTi+S
	 UbE7ABse1y8Ss3Llu5HWr4eS2dqyGZpnXRtyh24Cf8HMbZ2pe4gHxppi6w+aERMwO0ziO
	 xGPXwBdoSetkItWOob1tDrwjLPaai91jQJqpvvyu1UgLSaCP55lzMUXkAZSwIzAPvGB+g
	 0cnEo3j/eJXQHN0jNpV+JypXS1i7+wCT1oMJZFqLtw7Q+aTxP23z6NKMsBxjoOL3u/X6d
	 sdaTp/tkGyfTH7Cw8Q6pwsQTRuT/Woc6bI9qlRtLJbhVez/p5jeFY2bqkTnvxwJl+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C/J21omiFv2ZjuBgM+Xb27GUT2Ez3RoFNieIkJymEj4=;
	b=ZFEOYuaNB60x75jHdah4KCxstZHnj91rLcKHNCRqN48p6lBvP/FWuRj4miPYgtMCCXyc
	 OFwX3kg4F7MAUVY90bdD9S37V2OReW4pBzqshQFSpOxHzMdy18Ye5VleKo6hsz9JmID8+
	 C2ZCup7q+VT8D9m3BSi/tZcu1JgR+msUiqJ7jz41Gb8UwiVi2evjWjgc17qcFlyoh1943
	 u2X4bnGBArlBbqlBaNztMDPCEbV0HsUDDsK+3bENOmv1ipAfXorqXsaHGs2R9JHHWjV08
	 eGyKz7fboAhpdI7eTlFZ7GPkJdjYHQEK7O5zhvbiVDJ/5kGQswmxXed3hHWpKeP8GfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=k2U+I6Mm;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D2C606A31A
	for <linux-man@vger.kernel.org>; Wed,  9 Dec 2026 23:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=k2U+I6Mm
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id DB18F3FC4B
	for <linux-man@vger.kernel.org>; Wed,  9 Dec 2026 23:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796858273;
	bh=C/J21omiFv2ZjuBgM+Xb27GUT2Ez3RoFNieIkJymEj4=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc;
	b=k2U+I6MmlmQCRZ1/TpDQOKuq5tnYNHU6nbfijNc/L72YGPe/0HyynGNaCW0S6py/g
	 uFa2js4AWqTRxqpLjCbWomYuTU+XDYwwGKYg8uLi5egwu0/m8KlBV8/8WUe94DDXpm
	 h8Wy41LKS4kNqzi0BV+Cslj3D+mnioBFAOc1F9YiGVqempbeR4k1fUSsfIjjRFakHP
	 1EUNFy/DpFmd3B1YlYYnGWNSbM/LHCmZU7paPjsm2mbESkGImYkxXXf8AHDCQ0wBcU
	 mFXjOZjbFzGgIQtWDiAnyfwXwXV8bA4cw7XuiSH8Mw2SGKu/ChJwLoF1oeUTNNznfF
	 3OoYs52u1lmDJg0rHL20iTQhJEiozJJTW2+rJQoZhHQM5Nb/6q1FfI0+GO5TlJSRYY
	 1eNNU3O20ZjS9PaK3Ql+AFaQ0TyIxsXTwTN5Ir3KgjOZOMo9s8HtNz4nBfz9x38zIt
	 wcFsLE0RJdSkty5jbHfjA5n9VwxOyGtaL/5kE97oztcdE8bMp/bkiruSeTK998F0Wy
	 h0VG5/oB6ne5AysBNtUZ8UMpEPDzoEJXj6x/72TI8WsCI3TYCg8UAVXR04F8PluT8H
	 dSDIv4crSfMX1w0kLbPQcDIZaX5s7AUQkuaGhULmFTUvrtN9DnEBotHLFdw0+sGpDX
	 nSxBb00Bsmhd9gEwJzCcmVr8=
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86445b6e293so48448a34.2
        for <linux-man@vger.kernel.org>; Wed, 09 Dec 2026 15:17:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858272; x=1797463072;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C/J21omiFv2ZjuBgM+Xb27GUT2Ez3RoFNieIkJymEj4=;
        b=Uhm3bMRD8clKVxJmIdmUu1VYI8WR3yA2z559mCFuKsn0PFxPP0gVPd1TtDzfAJcNMN
         2y3sEeGnOwiDtPbEA6iorbTeEqAOJatpBXZEr5JbNRg5l4560EQGwMoT/a/K+Fnrtve1
         EQR+BppazkRLLTupbm6kJcZShm8tPL34B9VgyHhebKgwUDA/u+IqIwixF6KhN3pCIXb2
         2JCTZW+PhrnXkTUHmgYrQlKmMWU7zisp8DW/NuRAWWMV2ouTnbL1RtF8KcOvMG4QjTdp
         kXLF98Bz7lXF2ZQ07ANTtN28ZHSop57+8y2HF62emmIKlOxhyeuwOfRuVnK0wLi/ssIv
         N0SA==
X-Gm-Message-State: APuU4Z9xZo7zrsVU3DAl4aB0/CniUhZy5UjBv7LutAvU9ALiYbCKNyjH
	AK1XS1xoBkcnaW19v4zPxvZY0zDUYZT8GwGAszztvmPEX4kpgBWrtp9hYCw5itoLgvCbK3liAQN
	5oMF/3Pw6BoQ2xe1aroqCxm3QVzkTe94mapIK8kaOfSLJPIF1fHVQW22DR4nT3ZKac52AyNVw0g
	n+YNDitr1qNg==
X-Gm-Gg: AZFdTZf/+B6N7I8oLLwp8LbQcHwJRlZlv8NA4Qoej91Ow7mg1bnTjFI84orSEXpqOpM
	hR2nJKjtxR/gK/+zyHYNXqyHB07Gz98u3oIBVwn+Olk6Au6Ucj4H8rhMuhqJyiyGjTej7+tpfjp
	MTlXfBVk42xsIqdctN56s2GgDKv1i5Gf9L5rA/eQH4dJrJm04Nh5LoPWQSWECoo5aCCl/dzCGRP
	Z2yg7kKgoPodwT6fZ248RwiryDFtnADSM0oAsIIBmf0uFYL6xthKZIVcTwGTItLLmN2VVT9q9aK
	y/pBxEG3cdjtifbumVowATy/lGFToER1vxXVwPTo3KYfSQZZigt6hspiyfvIggML0VQN5Bfd8RR
	/12bqSCbSm5E8aWs3Gj7DyB5qgc9Ey3sA78hWh97D8omHRzSFTZWfnOYIMhi6gFwx9n3IkSe66z
	+cS7nNzTVHlPzM0Tpsy3afQckAVT4=
X-Received: by 2002:a05:6830:448d:b0:863:fb93:e619 with SMTP id 46e09a7af769-8643c1158abmr3503849a34.2.1796858272676;
        Wed, 09 Dec 2026 15:17:52 -0800 (PST)
X-Received: by 2002:a05:6830:448d:b0:863:fb93:e619 with SMTP id 46e09a7af769-8643c1158abmr3503835a34.2.1796858272358;
        Wed, 09 Dec 2026 15:17:52 -0800 (PST)
Received: from [127.0.1.1] ([2600:6c45:3000:1420:a2a9:73e8:7b29:5c61])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98262csm3553249a34.20.2026.12.09.15.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:17:51 -0800 (PST)
From: Wesley Hershberger <wesley.hershberger@canonical.com>
Date: Wed, 09 Dec 2026 17:17:33 -0600
Subject: [PATCH] man/man2/timerfd_create.2: Clarify bounds for
 timerfd_settime
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fix-timerfd-create-v1-1-e6fa1632f31b@canonical.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MSwqAMBDFriKzdqCtKNWriAvRV52FH6YiQvHuF
 peBJIkiVBCpKxIpboly7BlsWdC0jvsCljkzOeMa60zLQR6+ZIOGmSfFeIFb6ysPeNvUhnJ4KrL
 1T/vhfT+yHiFxZAAAAA==
X-Change-ID: 20261209-fix-timerfd-create-91838ee81650
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org, 
 Wesley Hershberger <wesley.hershberger@canonical.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1270;
 i=wesley.hershberger@canonical.com; h=from:subject:message-id;
 bh=d5n9qh9kOeVw2yxER907IhXzx/zM90m7s51hqfZT5g8=;
 b=owEB7QES/pANAwAKAfkogKziOh25AcsmYgBrGeGfXtRD8SKMFRwM1Cwm0rud+anVy2J9iQT20
 GMZ6rXInziJAbMEAAEKAB0WIQQsIHxFLwpehxEbQ8r5KICs4joduQUCaxnhnwAKCRD5KICs4jod
 ub0dC/42qFi4qP1R/WCdUI7bw9lhQqEmWIbpabfB49VzWF/WSHNnjbjQ3EoLIQkzxL60ASr1m24
 1Ge2iC03u825NpNW/lB46KNq2RbhIYCTsPHAnB/LuCJXAv2qqcElh3TxBWpW3J8rINeOqhAkN1G
 C8qaexoAWrGlF1kvwy1KfWuvMrsDyFQASaz4+ATHStIZ2J/6brgtF9iVBOYGvyZ9sl9SsXMSohD
 IPOLm4irQFLvTPd0fZD/jI7QUQyMQmLBXwoXuYvJr4gYOShtonyQFGjdMjboqk/XUkvvO5tqjoq
 TadKIb5TIGc+DCu3k5lWrG6sPzUuPDpw9FTV7fn6H+FB9nJrtqr/S77Ko3H4gXnf1P5O8czj7Ku
 FRjeZA3lJ12Vzi8YLAbAxSr99+khmFINY13RXMT6+rN5qPloLza4aA5FtLgg6eDc/GCjhWozN82
 L7Mac6HKsek/yNQV7ZFIyzwVobrcugaLckffiFck2ugHZeRNrE9RQtYGbtCYBNCVrZeVA=
X-Developer-Key: i=wesley.hershberger@canonical.com; a=openpgp;
 fpr=2C207C452F0A5E87111B43CAF92880ACE23A1DB9

See do_timerfd_settime, itimerspec64_valid, and timespec64_valid

Signed-off-by: Wesley Hershberger <wesley.hershberger@canonical.com>
---
This behavior seems marginally undocumented; I suspect that the
undocumented case (sec < 0) is relevant for a nasty little race
condition I'm working on in gnome-online-accounts.

I attempted to run the link/check make targets but they fail on the
futex_waitv.2. Happy to make adjustments as needed.
---
 man/man2/timerfd_create.2 | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/man/man2/timerfd_create.2 b/man/man2/timerfd_create.2
index 38a419e60..fc0f30bb4 100644
--- a/man/man2/timerfd_create.2
+++ b/man/man2/timerfd_create.2
@@ -465,9 +465,11 @@ See NOTES.
 .TP
 .B EINVAL
 .I new_value
-is not properly initialized (one of the
-.I tv_nsec
-falls outside the range zero to 999,999,999).
+is not properly initialized
+.RI ( tv_nsec
+> 999,999,999 or
+.I tv_sec
+< 0).
 .TP
 .B EINVAL
 .\" This case only checked since Linux 2.6.29, and Linux 2.2.2[78].some-stable-version.

---
base-commit: a8e1820619eb596a849f6ab858be446f9b2968d2
change-id: 20261209-fix-timerfd-create-91838ee81650

Best regards,
-- 
Wesley Hershberger <wesley.hershberger@canonical.com>

