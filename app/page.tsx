export default function Home() {
  return (
    <main className="mx-auto w-full ">
    <section className="overflow-hidden rounded-sm bg-[#1e500f] text-white shadow-[0_10px_28px_rgba(0,0,0,0.16)]">
      <header className="border-b border-white/10 px-4 py-3 md:px-8">
        <nav className="flex flex-col items-start gap-2">
          <a href="#" className="flex items-center gap-2.5">
            <span className="inline-flex h-7 w-7 items-center justify-center rounded-md bg-[#5d8f46] text-sm font-bold text-white">
              K
            </span>
            <span className="text-[42px] font-semibold leading-none tracking-tight">
              KlevaTutor
            </span>
          </a>
          <ul className="flex items-center gap-7 text-[36px] leading-none text-white/90">
            <li>
              <a href="#" className="hover:text-white">
                Home
              </a>
            </li>
            <li>
              <a href="#" className="hover:text-white">
                Find a Tutor
              </a>
            </li>
            <li>
              <a href="#" className="hover:text-white">
                Pricing
              </a>
            </li>
            <li>
              <a
                href="#"
                className="rounded-full border border-white/30 px-4 py-1.5 text-white hover:border-white/60"
              >
                Login
              </a>
            </li>
            <li>
              <a
                href="#"
                className="rounded-full border border-white/30 bg-white/6 px-5 py-1.5 text-white hover:bg-white/10"
              >
                Get Started
              </a>
            </li>
            <li>
              <button
                type="button"
                aria-label="More menu"
                className="inline-flex h-8 w-8 items-center justify-center rounded-md border border-white/30 text-[20px] text-white hover:bg-white/10"
              >
                ...
              </button>
            </li>
          </ul>
        </nav>
      </header>

      <div className="px-6 py-14 text-center md:px-10 md:py-20">
        <p className="mx-auto mb-6 inline-flex rounded-full border border-[#7fb06f] bg-[#336a22] px-4 py-1 text-xs font-medium text-[#d4ebca]">
          Now live in Nigeria &amp; Canada
        </p>
        <h1 className="text-4xl font-bold leading-tight md:text-6xl">
          Everything Tutors Need.
          <br />
          <span className="font-semibold italic text-[#b4d488]">
            All in One Place.
          </span>
        </h1>
        <p className="mx-auto mt-6 max-w-2xl text-base text-[#d5e7cf] md:text-xl">
          Everything tutors need to manage students, host live classes,
          assign homework and get paid without hassle.
        </p>
        <div className="mt-9 flex flex-wrap items-center justify-center gap-3">
          <a
            href="#"
            className="rounded-lg border border-[#7fb06f] bg-[#2f6a1f] px-6 py-2.5 text-sm font-semibold text-[#def0d9] hover:bg-[#3a7a27]"
          >
            Get Started
          </a>
          <a
            href="#"
            className="rounded-lg border border-[#7fb06f] px-6 py-2.5 text-sm font-semibold text-[#def0d9] hover:bg-white/10"
          >
            Find a Tutor
          </a>
        </div>
      </div>

      <div className="grid grid-cols-2 border-t border-white/10 text-center md:grid-cols-4">
        <div className="border-r border-white/10 px-3 py-4">
          <p className="text-3xl font-semibold text-[#e5f5dd]">12,400+</p>
          <p className="text-xs uppercase tracking-wide text-[#afd2a3]">
            Active Tutors
          </p>
        </div>
        <div className="border-r border-white/10 px-3 py-4">
          <p className="text-3xl font-semibold text-[#e5f5dd]">98K+</p>
          <p className="text-xs uppercase tracking-wide text-[#afd2a3]">
            Sessions Completed
          </p>
        </div>
        <div className="border-r border-white/10 px-3 py-4">
          <p className="text-3xl font-semibold text-[#e5f5dd]">N6M+</p>
          <p className="text-xs uppercase tracking-wide text-[#afd2a3]">
            Paid to Tutors
          </p>
        </div>
        <div className="px-3 py-4">
          <p className="text-3xl font-semibold text-[#e5f5dd]">4.9 / 5</p>
          <p className="text-xs uppercase tracking-wide text-[#afd2a3]">
            Average Rating
          </p>
        </div>
      </div>
    </section>

    <section className="rounded-sm bg-[#ebe8e1] px-6 py-10 md:px-10 md:py-12">
      <p className="text-xs font-semibold uppercase tracking-[0.2em] text-[#70956b]">
        Everything Tutors Need
      </p>
      <h2 className="mt-3 text-4xl font-semibold tracking-tight text-[#285326]">
        Your complete tutoring platform
      </h2>
      <p className="mt-3 max-w-3xl text-xl text-[#6f7d67]">
        Replace the WhatsApp chaos. One place for everything - students,
        sessions, homework and payments.
      </p>

      <div className="mt-8 grid gap-5 md:grid-cols-2">
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Manage your students
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            All your students in one dashboard - track sessions, progress
            and payments without switching apps.
          </p>
        </article>
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Host live classes
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Book a session and a Google Meet link auto-generates and is
            sent to your student instantly.
          </p>
        </article>
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Assign homework
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Set tasks after every class, students submit in-app and you
            grade with one click.
          </p>
        </article>
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Get paid without hassle
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Students pay online via Paystack or Stripe. Your money lands
            automatically in NGN, USD, GBP or EUR.
          </p>
        </article>
      </div>
    </section>

    <section className="rounded-sm bg-[#ebe8e1] px-6 py-10 md:px-10 md:py-12">
      <p className="text-xs font-semibold uppercase tracking-[0.2em] text-[#70956b]">
        How It Works
      </p>
      <h2 className="mt-3 text-5xl font-semibold tracking-tight text-[#285326]">
        Start teaching in 3 steps
      </h2>
      <div className="mt-6 grid gap-4 md:grid-cols-3">
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <div className="mb-5 inline-flex h-8 w-8 items-center justify-center rounded-full bg-[#2f6a1f] text-sm font-bold text-white">
            1
          </div>
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Create your profile
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Set your subjects, rate and availability. Share your unique
            KlevaTutor link with students anywhere.
          </p>
        </article>
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <div className="mb-5 inline-flex h-8 w-8 items-center justify-center rounded-full bg-[#2f6a1f] text-sm font-bold text-white">
            2
          </div>
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Get booked and go live
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Students book and pay online. A Google Meet link auto-generates
            and is sent to both of you instantly.
          </p>
        </article>
        <article className="rounded-2xl border border-[#d3d7cd] bg-white/75 p-6">
          <div className="mb-5 inline-flex h-8 w-8 items-center justify-center rounded-full bg-[#2f6a1f] text-sm font-bold text-white">
            3
          </div>
          <h3 className="text-3xl font-semibold text-[#2e5c2b]">
            Teach, assign and earn
          </h3>
          <p className="mt-2 text-xl text-[#6f7d67]">
            Run your class, set homework and receive your payout
            automatically - no chasing, no hassle.
          </p>
        </article>
      </div>
    </section>

    <section className="mt-0 bg-[#1e500f] px-6 py-14 text-center text-white md:px-10">
      <h2 className="text-4xl font-bold md:text-5xl">
        Your classroom, anywhere
      </h2>
      <p className="mx-auto mt-3 max-w-xl text-lg text-[#cce2c6]">
        Join KlevaTutor today - free to start, no credit card needed
      </p>
      <div className="mt-7">
        <a
          href="#"
          className="rounded-xl border border-[#7fb06f] bg-[#2f6a1f] px-7 py-3 text-sm font-semibold text-[#def0d9] hover:bg-[#3a7a27]"
        >
          Get Started Free
        </a>
      </div>
    </section>

    <footer className="bg-[#13340a] px-6 py-8 text-[#c6dfbe] md:px-10">
      <div className="flex flex-col gap-8 md:flex-row md:items-start md:justify-between">
        <div>
          <p className="text-2xl font-semibold text-white">KlevaTutor</p>
          <p className="mt-1 text-sm text-[#99be8f]">Your classroom, anywhere</p>
        </div>
        <ul className="flex flex-wrap items-center gap-x-8 gap-y-3 text-sm">
          <li>
            <a href="#" className="hover:text-white">
              About Us
            </a>
          </li>
          <li>
            <a href="#" className="hover:text-white">
              Privacy Policy
            </a>
          </li>
          <li>
            <a href="#" className="hover:text-white">
              Terms
            </a>
          </li>
          <li>
            <a href="#" className="hover:text-white">
              Instagram
            </a>
          </li>
          <li>
            <a href="#" className="hover:text-white">
              Facebook
            </a>
          </li>
        </ul>
      </div>
      <div className="mt-8 border-t border-[#2d5823] pt-4 text-right text-xs text-[#87af7b]">
        Brought to you by Loyalty First Inc.
      </div>
    </footer>
  </main>
  );
}
