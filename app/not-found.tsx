import type { Metadata } from "next";
import Link from "next/link";
import ResponsivePhoto from "@/components/photos/ResponsivePhoto";
import { notFoundPhoto } from "@/data/photos";
import { cn } from "@/lib/cn";

export const metadata: Metadata = {
  title: "Page not found",
};

const buttonClasses = cn(
  // Same shape and type as the contact modal's email button, in reverse
  "inline-block border-2 border-cream bg-cream px-8 py-8 font-serif text-[0.8rem] font-semibold tracking-[2px] text-black uppercase md:px-10 md:py-3.75 md:text-[0.9rem]",
  // Hover and keyboard focus: becomes an outline
  "transition-colors hover:bg-transparent hover:text-cream focus-visible:bg-transparent focus-visible:text-cream",
);

export default function NotFound() {
  return (
    <div className="relative flex flex-1 flex-col items-center justify-end overflow-hidden">
      {/* No `priority` here: Next.js sends this page's content along with every
      page, and a high-priority image would be preloaded on all of them. */}
      <ResponsivePhoto
        photo={notFoundPhoto}
        sizes="(min-width: 48rem) 50vw, 80vh"
        className="absolute inset-0 size-full object-cover"
      />
      <div className="relative flex flex-col items-center gap-6 px-6 pb-16">
        <h1 className="font-serif text-nav">Page not found</h1>
        <Link href="/" className={buttonClasses}>
          Back to home
        </Link>
      </div>
    </div>
  );
}
