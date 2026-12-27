Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391892;
	b=ZV/oarvDN925W51f7XGYN5uEhjLK/wB1mm3HkLJOT5bU8Ir53fqzXSXjPLi/y7tcWHxn
	 k1H4hgUwmvIeOVsa21jM25kHKTqWGtO19P67WLrwtz1pAeVitfyY1L4pi1BLg7JB2VZ4L
	 inxU/JfOg1PDpIsgbcgLhsAcfogNm4ujhHopkvSKAIPMkwCqtxCazvQkcLm9sqLLcRC+3
	 59ECTC/eXPEYHhLbDuvlAGv5AVlqKsmMlbiMInDIKEu/tnuKdfnOjpcUnBJG48zDNau45
	 0t/+iurVZhnvTuQhI4KcJCD54oKBlGIdEQJn6HeBkuLlO5JoXDTgKKHU4efxxRBHvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391892;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=EWZb3hpCRaeTEBm8yzx0eL9iTZLPDft5SB9QctDp0dE=;
	b=K9FLRh3tUSLbWdUuGgd7VqpV7DKXu4P1KRBbOwQU+4j/xHx127yM8LdYqt48cW0v/Swi
	 UuYiac75RK2xf0H2iVtkykbwYfgqi8LzcmwKRehu3QsCrWXLPE02TtstwURz9Lxe7zVjy
	 9P057leHzPKFvXjCquM5ptgkO8depv2M7DcLQfgmikXi4PSuNylOSTHZU+tvjT+eWOQaM
	 m1RSE0dLGmBBie2dt+SdrG+sFjvJfpWwy0qUGuKFL5T7ru6n6U5GApHOEpns6Hq4Z9QGs
	 wdduqYUMQ6PPvlqCgdvTegR8MTNy8cB89KIVK+VZbv31S3EudZxMpcUtRV+mx6s7Inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDdrCmye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC02606A31A
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 17:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDdrCmye
Received: by smtp.kernel.org (Postfix) with ESMTPS id 634151F000DA
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 17:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798391892;
	bh=EWZb3hpCRaeTEBm8yzx0eL9iTZLPDft5SB9QctDp0dE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=JDdrCmyeyyaMGxYWxPXMWmIk8JmV71008oR0M5FQQ2NpE+RkUkntkpjDr4ok3MGnS
	 LluYqG8M9Cjh3Yj9xtM1WoP6R8wlKHH5+0dtuqH2R8YWcpsFYpj2RcVeEFbyfYrpjO
	 RHXLZilJzLjhQOwXn9nZYlGmdRM26o8VwH+tCO3L5EKPG7Y98d+LUEgj+kL/PZep+4
	 ra4vGn/KiAgxcirlwiUig0UimhvUPWRTT8pnnOJQeyIBjVLTbsJo8L3M+pcRDkpOKh
	 THJHf0DlC8BvwyV3Lyz7eozZ5ZwH5ncJqbrHlGgJQMGvCyUMR2edupn8RxUrx/2Gde
	 LiG9vOFlEUKIg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 5FACD24006A1; Sun, 27 Dec 2026 17:18:12 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-man@vger.kernel.org
Subject: [Bug 222493] Wrong signature for (w)memcpy and (w)memmove
Date: Sun, 27 Dec 2026 17:18:12 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo
 documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Product: Documentation
X-Bugzilla-Component: man-pages
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: alx+linux-man@kernel.org
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: documentation_man-pages@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222493-11311-gd26JBxf5Q@https.bugzilla.kernel.org/>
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

--- Comment #2 from alx+linux-man@kernel.org ---
Hi Doug,

> Date: 2026-12-27 16:24:41+0000
> From: bugzilla-daemon@kernel.org
>
> https://bugzilla.kernel.org/show_bug.cgi?id=3D222493
>=20
> --- Comment #1 from Douglas McILroy (douglas.mcilroy@dartmouth.edu) ---
> Both declarations appear to be mischievous. The proposed declaration
> can't be right. The dimensions [n] of the first two parameters are out
> of the scope of n,

Indeed.

> and the notion of an array of voids is nonsense.

It's nonsense according to the current standard (and dialects).

However, think about it:

The main issue here is having an array of N elements of an incomplete
type (void is just an incomplete object type).  Here's a less weird
case:

        $ cat in.c=20
        struct incomplete;
        void f(struct incomplete x[42]);

        $ gcc -Wall -Wextra in.c=20
        in.c:2:26: error: array type has incomplete element type =E2=80=98s=
truct
incomplete=E2=80=99
            2 | void f(struct incomplete x[42]);
              |                          ^

In reality, there's no reason to reject such a function prototype, as
the size of the element is unimportant here.  We're just passing a
pointer around.  We're discussing in the C committee about this, and
some of us are working to allow this, as that number of elements gives
us information that would be useful for static analyzers, and at a
minimum it's good for documentation.

With void, it'd be the same, more or less.  We know it's a pointer to N
elements, even though we don't know what those elements are.  In a
function prototype, that information is interesting, IMO: both for
documentation and static analysis.

<https://www.open-std.org/jtc1/sc22/wg14/www/docs/n3839.htm>


Have a lovely night!
Alex

> The first two parameters must be pointers as they were originally, not
> arrays.
>=20
> Doug
>=20
> On Sun, Dec 27, 2026 at 8:56=E2=80=AFAM <bugzilla-daemon@kernel.org> wrot=
e:
> >
> > https://bugzilla.kernel.org/show_bug.cgi?id=3D222493
> >
> >             Bug ID: 222493
> >            Summary: Wrong signature for (w)memcpy and (w)memmove
> >            Product: Documentation
> >            Version: unspecified
> >           Hardware: All
> >                 OS: Linux
> >             Status: NEW
> >           Severity: normal
> >           Priority: P3
> >          Component: man-pages
> >           Assignee: documentation_man-pages@kernel-bugs.osdl.org
> >           Reporter: bigon@bigon.be
> >         Regression: No
> >
> > Hello,
> >
> > The signatures of the (w)memcpy and (w)memmove functions in the manpages
> seem
> > wrong, for example:
> >
> >      void *memmove(size_t n;
> >                    void dest[n], const void src[n], size_t n);
> >
> > That should be the following, isn't it?
> >
> >      void *memmove(void dest[n], const void src[n], size_t n);
> >
> >
> > This has also been reported on the debian BTS:
> > https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1148081
> >
> > --
> > You are receiving this mail because:
> > You are watching the assignee of the bug.
>=20
> --=20
> You are receiving this mail because:
> You are watching the assignee of the bug.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
