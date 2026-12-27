Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388682;
	b=3inZkgDXuAc3Tn2LGZpcGU9b/DZUTJeUa/cWtk1G4zMxPN3l2H6fkKazWJu2ae10aVsh
	 yfggmW4FMRE60+U3qVLG45P8MkIROLmqXEBoCAgwh00IsTrPpEZ3aUhDMHK0jlatjnRRq
	 +UYWk2T74UZIPnvcBeNmT8yMYL4+a1mehAidb8nAEeVkc6sL18WByaPHTKxznI53xgZPk
	 QT4J1GFYwetqCje4VWZ8DoVfKx3yW7DxYu1gybgxp5n8VGcMkMyLjwAilBQHkSm1oQemR
	 WNYiVkGcA+SBCdtyFnJ+s8nTvWEC8Ic03aicBCipSb9zEPWl3P8D2Iw7oGRYTd/Gmxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388682;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=HtMeaQKFY1Gpr6j/zitrxx6+wVrPhM6FyTCCTbWYWMU=;
	b=QtLs/AINhr/Kgeae0kz/d4z1itgvkoa6X29qld0yHQo/mEyoln6Re5VQoQLM/mRnwMfT
	 zejb6m1rdz9C05ApsFVA70SRdXEHNzjT1uMGQM80peQNEyO+UlHpPVT9C2ZmKfBGD5FHp
	 olATzfCOfwWrkegogRd7MpxLnP9BONGnIE7UE8VHwugJSXAb54Ay5ZWP7UXU2xSR6ZrHM
	 oeLbteCOVox/OToIgEM9+b8NgkJk9bRaSBkQs42q/kJqLBmu6V5pjitUUjWR6JoY0Zy59
	 TDjvMBtu/yk+TzYFffCJp6xVaz/ZUC7qULkhkkegEO9sdyn0Ot4nlE5MgbcAblMaSSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C4MVc/yp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664AE606A31A
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 16:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4MVc/yp
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0BB401F000D9
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 16:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388682;
	bh=HtMeaQKFY1Gpr6j/zitrxx6+wVrPhM6FyTCCTbWYWMU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=C4MVc/ypq3HZE2xWGFPAgJkYH0QEJiS5OGyMEcVWNI3xGfRCELHrVZb12gbV88Iba
	 m57rL5KXo5hKn9a1zLrKHk87TdYvu79K+s9A/uOyTZfNWMZiyuEXp1AunGEzmV7e/C
	 3Tku5GHr6+iyBs9lX8XfgnnL8G+OryXj/QcNhdXq46cTvQ+nXbrGWes2GAvxgj5/j5
	 xZpe+Y/hGl7zt1u2XvDP9sV2CTmXZwmvbyDOCL5AAaU76qFrJuSVMjUqxcbBfTSCDE
	 vp9rHvby38GniswORJnPGiUcvEHbkLkAuHfbG1e0rjZ57Cwe62kqJfK+I3xSPr3ik4
	 riF+jMkLhujTA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 07C0C240069E; Sun, 27 Dec 2026 16:24:42 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-man@vger.kernel.org
Subject: [Bug 222493] Wrong signature for (w)memcpy and (w)memmove
Date: Sun, 27 Dec 2026 16:24:41 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo
 documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Product: Documentation
X-Bugzilla-Component: man-pages
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: douglas.mcilroy@dartmouth.edu
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222493-11311-lOf37Fovh6@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222493-11311@https.bugzilla.kernel.org/>
References: <bug-222493-11311@https.bugzilla.kernel.org/>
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

--- Comment #1 from Douglas McILroy (douglas.mcilroy@dartmouth.edu) ---
Both declarations appear to be mischievous. The proposed declaration
can't be right. The dimensions [n] of the first two parameters are out
of the scope of n, and the notion of an array of voids is nonsense.
The first two parameters must be pointers as they were originally, not
arrays.

Doug

On Sun, Dec 27, 2026 at 8:56=E2=80=AFAM <bugzilla-daemon@kernel.org> wrote:
>
> https://bugzilla.kernel.org/show_bug.cgi?id=3D222493
>
>             Bug ID: 222493
>            Summary: Wrong signature for (w)memcpy and (w)memmove
>            Product: Documentation
>            Version: unspecified
>           Hardware: All
>                 OS: Linux
>             Status: NEW
>           Severity: normal
>           Priority: P3
>          Component: man-pages
>           Assignee: documentation_man-pages@kernel-bugs.osdl.org
>           Reporter: bigon@bigon.be
>         Regression: No
>
> Hello,
>
> The signatures of the (w)memcpy and (w)memmove functions in the manpages =
seem
> wrong, for example:
>
>      void *memmove(size_t n;
>                    void dest[n], const void src[n], size_t n);
>
> That should be the following, isn't it?
>
>      void *memmove(void dest[n], const void src[n], size_t n);
>
>
> This has also been reported on the debian BTS:
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1148081
>
> --
> You are receiving this mail because:
> You are watching the assignee of the bug.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
