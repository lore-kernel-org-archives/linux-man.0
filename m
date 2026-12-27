Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379768;
	b=tQcO3QXO3YtpRXP377cubbf0YHSZeZ2MEMjball3AUD3fcy70jDM9bWi9zuIDGnImb6N
	 YeeW66e+5Q997vdNhNcwRi1ygpC4GYNlFWH/Pu29KknaqnAQOwFxvvdFHN5tbFWhhZXOr
	 MEKRW73w6G52hqk3/nYQ/c1j4z++Th9ttgsJFPwv4iImpuMVN22sgyA3A+1jLOYQmxzuR
	 fm3x9QRPN3xmKChqHe+TcaDNkp4SoS1dZQ7cH14kkoDZYzBblmxq+d2um/ttQM6ERK+CB
	 2Chef0kvO8G/sYcCq38XfkLM21mQnYGb+UnJt6Kgg2sQYucdGy6sqxlQz9tnYa9WIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379768;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=wNy9+yzKUywyOr4tHe3d4exEs5QE+/PNArTbYrYoOvw=;
	b=zPWyJ1R34H+HhHiu6hzPwRpMSENgALS5G9xIhcAQ3Xrx/1tvxsRrQsUscWpqlvj0EW6d
	 KxIOQvoSrHHRRZlbK9EE3NPhhB9nd1HvxDnqvdREDOpjlrqDaESCGMMONjIYxHIWiIO9H
	 3yzr/ydy2h5FupXPMwFgUB0JUzacY/FV2YQAMm7WeC9bRzGV3648QPfqF9Y7n0rue6UTy
	 bkXyKpCWQvbeNK6hpXQ/Bw2b5AI3nEtru/M7YA5HrAfT/3fgriYdkWGKb1SbZy7Co1vVB
	 Cc7QQ0akdwUWijWiKTVi/JzZIic3Hl59oIL7l6bI7dvUizSjWYfY6MddP/0/3MGEtRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHLSChPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D256606A31A
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 13:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHLSChPa
Received: by smtp.kernel.org (Postfix) with ESMTPS id B2EAB1F000D9
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 13:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798379767;
	bh=wNy9+yzKUywyOr4tHe3d4exEs5QE+/PNArTbYrYoOvw=;
	h=From:To:Subject:Date;
	b=DHLSChPagcv5eX6C2qTiBfMsCJIlK58BC4VDIDZ15E07PBJa6MseKWSqZHDi1dwRD
	 F5bsFMmSyMXdCLv03Ah0NLR/7/SQxDbDBbs6NfiwHGfBPAygBUeF+Dlxma9vVstJAa
	 LSQUxHH5tD1yh0qgKbVRRkICVSYR55zSxx4HVtFHWmozjHetuL8MeUMP2jP+HhSixY
	 DI35ywASkmq+No3Xb5BNcPdXlxghudGYE0l2c6BOhFOfcByiKa6AOJkzXW8EpUSXkQ
	 vSZGj1hZXYuoyhYeUGUCf+il8nr7sZZFEV/GkHREXPWp336ooNRN4ogk/ueDQjFZ/L
	 9kVCXb9ZyQr0w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id AA9E2240069F; Sun, 27 Dec 2026 13:56:07 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-man@vger.kernel.org
Subject: [Bug 222493] New: Wrong signature for (w)memcpy and (w)memmove
Date: Sun, 27 Dec 2026 13:56:07 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo
 documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Product: Documentation
X-Bugzilla-Component: man-pages
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: bigon@bigon.be
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222493-11311@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222493

            Bug ID: 222493
           Summary: Wrong signature for (w)memcpy and (w)memmove
           Product: Documentation
           Version: unspecified
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: man-pages
          Assignee: documentation_man-pages@kernel-bugs.osdl.org
          Reporter: bigon@bigon.be
        Regression: No

Hello,

The signatures of the (w)memcpy and (w)memmove functions in the manpages se=
em
wrong, for example:

     void *memmove(size_t n;
                   void dest[n], const void src[n], size_t n);

That should be the following, isn't it?

     void *memmove(void dest[n], const void src[n], size_t n);


This has also been reported on the debian BTS:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1148081

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
