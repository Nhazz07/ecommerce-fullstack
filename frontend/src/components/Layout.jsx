/* eslint-disable react-refresh/only-export-components */
import {
  ArrowRight,
  ChevronRight,
  Globe,
  Heart,
  LogOut,
  Menu,
  Moon,
  Package,
  Search,
  ShoppingBag,
  Sun,
  User,
  X,
} from "lucide-react";
import { Link, NavLink, useNavigate, useLocation } from "react-router-dom";
import { useContext, useEffect, useRef, useState } from "react";
import { StoreContext } from "../context/StoreContext";
import { CartDrawer } from "./CartDrawer";
import { QuickViewModal } from "./QuickViewModal";
import { ToastContainer } from "./Toast";

export const money = (value) =>
  new Intl.NumberFormat("en-US", { style: "currency", currency: "USD" }).format(Number(value || 0));

export function Layout({ children }) {
  const { cart, user, signOut, openCartDrawer, wishlists, theme, setTheme, showToast } = useContext(StoreContext);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [accountOpen, setAccountOpen] = useState(false);
  const [searchOpen, setSearchOpen] = useState(false);
  const [term, setTerm] = useState("");
  const [newsletterEmail, setNewsletterEmail] = useState("");
  const searchInputRef = useRef(null);
  const accountMenuRef = useRef(null);
  const navigate = useNavigate();
  const location = useLocation();

  const isDark = theme === "dark";
  const toggleTheme = () => setTheme((prev) => (prev === "dark" ? "light" : "dark"));

  const count = cart.reduce((sum, item) => sum + item.quantity, 0);
  const wishlistCount = wishlists
    ? wishlists.reduce((total, list) => total + (list.productIds?.length || 0), 0)
    : 0;

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (accountMenuRef.current && !accountMenuRef.current.contains(event.target)) {
        setAccountOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  useEffect(() => {
    setMobileMenuOpen(false);
    setSearchOpen(false);
    setAccountOpen(false);
  }, [location.pathname]);

  const goSearch = (event) => {
    event.preventDefault();
    if (!term.trim()) return;
    navigate(`/shop?q=${encodeURIComponent(term.trim())}`);
    setSearchOpen(false);
    setMobileMenuOpen(false);
  };

  const handleSearchToggle = () => {
    setSearchOpen((prev) => {
      if (!prev) {
        setTimeout(() => searchInputRef.current?.focus(), 100);
      }
      return !prev;
    });
  };

  const logOut = () => {
    signOut();
    setMobileMenuOpen(false);
    setAccountOpen(false);
    navigate("/", { replace: true });
  };

  const handleSubscribe = (e) => {
    e.preventDefault();
    if (!newsletterEmail.trim()) return;
    showToast("You're on the list for exclusive anime drops!", "success", "Subscribed");
    setNewsletterEmail("");
  };

  const leftLinks = [
    { label: "The Drop", to: "/series" },
    { label: "Shop All", to: "/shop" },
    { label: "Categories", to: "/categories" },
    { label: "Brands", to: "/brands" },
  ];

  const mobileLinks = [
    ...leftLinks,
    ...(user ? [{ label: "Orders", to: "/orders" }] : []),
  ];

  return (
    <div className="flex min-h-screen flex-col overflow-x-clip bg-[#FBF9F3] text-[#151515] dark:bg-[#0D0E12] dark:text-white selection:bg-[#FF640A] selection:text-black transition-colors duration-200">
      {/* Exact Crunchyroll Store 48px Black Top Announcement Bar */}
      <aside
        aria-label="Membership banner"
        className="relative z-40 flex h-12 items-center bg-black text-white"
      >
        <div className="mx-auto flex w-full max-w-[1440px] items-center justify-between px-4 sm:px-6 lg:px-10">
          <span className="truncate text-xs sm:text-[15px] font-bold tracking-normal text-white">
            Exclusively for Mega and Ultimate Fans.
          </span>
          <Link
            to="/shop"
            className="ml-4 inline-flex shrink-0 items-center gap-0.5 text-xs sm:text-[15px] font-bold text-[#FF640A] hover:underline"
          >
            <span>Learn More</span>
            <ChevronRight size={15} strokeWidth={2.5} />
          </Link>
        </div>
      </aside>

      {/* Exact Crunchyroll Store 72px White Header (elevation 0, centered brand) */}
      <header className="sticky top-0 z-30 bg-white dark:bg-[#171920] transition-colors duration-200">
        <div className="mx-auto grid h-[72px] max-w-[1440px] grid-cols-[1fr_auto_1fr] items-center px-4 sm:px-6 lg:px-10">
          {/* Left Navigation Links with #8E8774 vertical dividers */}
          <div className="flex items-center">
            <button
              type="button"
              aria-label={mobileMenuOpen ? "Close navigation menu" : "Open navigation menu"}
              onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
              className="icon-button md:hidden"
            >
              {mobileMenuOpen ? <X size={20} /> : <Menu size={20} />}
            </button>

            <nav
              aria-label="Main Navigation"
              className="hidden md:flex items-center text-[17px] leading-none font-bold"
            >
              {leftLinks.map(({ label, to }, idx) => (
                <div key={to} className="flex items-center">
                  {idx > 0 && (
                    <span className="mx-4 h-4 w-px bg-[#8E8774]/60 dark:bg-[#2E313D]" aria-hidden="true" />
                  )}
                  <NavLink
                    to={to}
                    className={({ isActive }) =>
                      `transition-colors duration-150 ${
                        isActive
                          ? "text-[#FF640A]"
                          : "text-black hover:text-[#FF640A] dark:text-white dark:hover:text-[#FF640A]"
                      }`
                    }
                  >
                    {label}
                  </NavLink>
                </div>
              ))}
            </nav>
          </div>

          {/* Center Brand Wordmark (Exact Crunchyroll Store centered logo lockup) */}
          <Link to="/" className="flex items-center justify-center gap-2 group">
            <span className="flex h-8 w-8 items-center justify-center rounded-full bg-[#FF640A] text-white font-display font-bold text-base group-hover:bg-[#E05200] transition-colors">
              A
            </span>
            <span className="flex items-baseline gap-1.5 leading-none">
              <span className="font-display text-2xl sm:text-[26px] font-bold tracking-[-0.03em] text-[#FF640A]">
                anteiku
              </span>
              <span className="font-display text-base sm:text-lg font-bold tracking-[-0.02em] text-black dark:text-white">
                store
              </span>
            </span>
          </Link>

          {/* Right Action Bar */}
          <div className="flex items-center justify-end gap-1 sm:gap-2">
            {searchOpen ? (
              <form onSubmit={goSearch} className="relative hidden sm:flex items-center">
                <input
                  ref={searchInputRef}
                  type="text"
                  value={term}
                  onChange={(e) => setTerm(e.target.value)}
                  placeholder="Search accessories..."
                  className="h-9 w-44 lg:w-56 rounded-full border border-[#FF640A] bg-[#FBF9F3] pl-3.5 pr-8 text-xs text-black placeholder:text-[#8E8774] outline-none dark:bg-[#22252E] dark:text-white"
                />
                <button
                  type="button"
                  onClick={() => setSearchOpen(false)}
                  aria-label="Close search"
                  className="absolute right-2.5 text-[#8E8774] hover:text-[#FF640A]"
                >
                  <X size={13} />
                </button>
              </form>
            ) : null}

            {/* Log In / Account */}
            {user ? (
              <div className="relative flex items-center" ref={accountMenuRef}>
                <button
                  type="button"
                  aria-label="Account menu"
                  aria-haspopup="menu"
                  aria-expanded={accountOpen}
                  onClick={() => setAccountOpen(!accountOpen)}
                  className="hidden sm:inline-flex items-center gap-1.5 px-2 py-1 text-[17px] leading-none font-bold text-black hover:text-[#FF640A] dark:text-white dark:hover:text-[#FF640A] transition-colors"
                >
                  <User size={16} />
                  <span className="max-w-[96px] truncate">{user.username || "Account"}</span>
                </button>
                <button
                  type="button"
                  aria-label="Account menu"
                  onClick={() => setAccountOpen(!accountOpen)}
                  className="icon-button sm:hidden"
                >
                  <User size={19} />
                </button>

                {accountOpen && (
                  <div
                    role="menu"
                    aria-label="Account options"
                    className="absolute right-0 top-full z-40 mt-2 w-56 rounded-lg border border-[#E5E2DA] bg-white p-1.5 shadow-xl dark:border-[#262933] dark:bg-[#171920]"
                  >
                    <div className="border-b border-[#E5E2DA] px-3 py-2.5 dark:border-[#262933]">
                      <p className="text-[10px] font-bold uppercase tracking-wider text-[#FF640A]">
                        Member Profile
                      </p>
                      <p className="mt-0.5 truncate text-xs font-bold text-black dark:text-white">
                        {user.username || user.email || "Collector"}
                      </p>
                    </div>
                    <div className="py-1">
                      <Link
                        role="menuitem"
                        to="/account"
                        onClick={() => setAccountOpen(false)}
                        className="flex items-center gap-2.5 rounded px-3 py-2 text-xs font-semibold text-[#59595B] hover:bg-[#FBF9F3] hover:text-[#FF640A] dark:text-[#D4D4D8] dark:hover:bg-[#22252E]"
                      >
                        <User size={14} />
                        <span>Profile &amp; Addresses</span>
                      </Link>
                      <Link
                        role="menuitem"
                        to="/orders"
                        onClick={() => setAccountOpen(false)}
                        className="flex items-center gap-2.5 rounded px-3 py-2 text-xs font-semibold text-[#59595B] hover:bg-[#FBF9F3] hover:text-[#FF640A] dark:text-[#D4D4D8] dark:hover:bg-[#22252E]"
                      >
                        <Package size={14} />
                        <span>Order History</span>
                      </Link>
                      <Link
                        role="menuitem"
                        to="/wishlist"
                        onClick={() => setAccountOpen(false)}
                        className="flex items-center gap-2.5 rounded px-3 py-2 text-xs font-semibold text-[#59595B] hover:bg-[#FBF9F3] hover:text-[#FF640A] dark:text-[#D4D4D8] dark:hover:bg-[#22252E]"
                      >
                        <Heart size={14} />
                        <span>Wishlist</span>
                      </Link>
                    </div>
                    <div className="border-t border-[#E5E2DA] pt-1 dark:border-[#262933]">
                      <button
                        role="menuitem"
                        type="button"
                        onClick={logOut}
                        className="flex w-full items-center gap-2.5 rounded px-3 py-2 text-xs font-semibold text-[#8E8774] hover:bg-[#FBF9F3] hover:text-[#FF640A] dark:hover:bg-[#22252E]"
                      >
                        <LogOut size={14} />
                        <span>Sign Out</span>
                      </button>
                    </div>
                  </div>
                )}
              </div>
            ) : (
              <Link
                to="/login"
                className="hidden sm:inline-flex items-center px-2 py-1 text-[17px] leading-none font-bold text-black hover:text-[#FF640A] dark:text-white dark:hover:text-[#FF640A] transition-colors"
              >
                Log In
              </Link>
            )}

            <span className="hidden sm:inline-block mx-1 h-4 w-px bg-[#8E8774]/60 dark:bg-[#2E313D]" aria-hidden="true" />

            {/* Search Icon */}
            {!searchOpen && (
              <button
                type="button"
                aria-label="Open search bar"
                onClick={handleSearchToggle}
                className="icon-button hidden sm:grid"
                title="Search"
              >
                <Search size={19} strokeWidth={2} />
              </button>
            )}

            {/* Locale indicator like Crunchyroll Store (EN) */}
            <span className="hidden lg:inline-flex items-center gap-1 px-1.5 text-xs font-bold text-black dark:text-white select-none">
              <Globe size={16} strokeWidth={1.8} />
              <span>EN</span>
            </span>

            {/* Theme Mode Switcher */}
            <button
              type="button"
              onClick={toggleTheme}
              aria-label={isDark ? "Switch to light mode" : "Switch to dark mode"}
              aria-pressed={isDark}
              title={isDark ? "Switch to light mode" : "Switch to dark mode"}
              className="icon-button"
            >
              {isDark ? (
                <Sun size={18} strokeWidth={2} className="text-[#FF640A]" />
              ) : (
                <Moon size={18} strokeWidth={2} />
              )}
            </button>

            {/* Wishlist Link */}
            <Link
              aria-label="Wishlist"
              to="/wishlist"
              className="relative icon-button hidden sm:grid"
              title="Saved Wishlist"
            >
              <Heart size={18} strokeWidth={2} />
              {wishlistCount > 0 && (
                <span className="absolute top-0.5 right-0.5 flex h-4 min-w-4 items-center justify-center rounded-full bg-[#2ABDBB] px-1 text-[9px] font-bold text-black">
                  {wishlistCount}
                </span>
              )}
            </Link>

            {/* Shopping Bag Button */}
            <button
              type="button"
              aria-label="Open shopping bag"
              onClick={openCartDrawer}
              className="relative icon-button"
              title="Shopping Bag"
            >
              <ShoppingBag size={19} strokeWidth={2} />
              {count > 0 && (
                <span className="absolute top-0.5 right-0.5 flex h-4 min-w-4 items-center justify-center rounded-full bg-[#FF640A] px-1 text-[10px] font-bold text-black">
                  {count}
                </span>
              )}
            </button>
          </div>
        </div>

        {/* Mobile Navigation Drawer */}
        {mobileMenuOpen && (
          <div className="border-t border-[#E5E2DA] bg-white px-4 py-6 md:hidden dark:border-[#262933] dark:bg-[#171920]">
            <form
              onSubmit={goSearch}
              className="mb-5 flex rounded-full border border-[#E5E2DA] bg-[#FBF9F3] focus-within:border-[#FF640A] dark:border-[#2E313D] dark:bg-[#22252E]"
            >
              <input
                aria-label="Search products"
                value={term}
                onChange={(e) => setTerm(e.target.value)}
                className="min-w-0 flex-1 bg-transparent px-4 py-2.5 text-sm text-black placeholder:text-[#8E8774] outline-none dark:text-white"
                placeholder="Search anime accessories..."
              />
              <button type="submit" aria-label="Search" className="px-4 text-[#FF640A]">
                <Search size={17} />
              </button>
            </form>

            <nav
              aria-label="Mobile Navigation"
              className="divide-y divide-[#E5E2DA] border-y border-[#E5E2DA] dark:divide-[#262933] dark:border-[#262933]"
            >
              {mobileLinks.map(({ label, to }) => (
                <NavLink
                  key={to}
                  to={to}
                  onClick={() => setMobileMenuOpen(false)}
                  className={({ isActive }) =>
                    `flex items-center justify-between py-3.5 text-base font-bold transition-colors ${
                      isActive ? "text-[#FF640A]" : "text-black hover:text-[#FF640A] dark:text-white"
                    }`
                  }
                >
                  <span>{label}</span>
                  <ArrowRight size={15} className="text-[#FF640A]" />
                </NavLink>
              ))}
            </nav>

            <div className="mt-6 flex flex-col gap-2">
              {user ? (
                <>
                  <Link
                    to="/account"
                    onClick={() => setMobileMenuOpen(false)}
                    className="flex items-center gap-2 py-2 text-sm font-bold text-black dark:text-white"
                  >
                    <User size={15} className="text-[#FF640A]" />
                    <span>My Account ({user.username || user.email})</span>
                  </Link>
                  <button
                    type="button"
                    onClick={logOut}
                    className="flex items-center gap-2 py-2 text-left text-sm font-semibold text-[#8E8774] hover:text-[#FF640A]"
                  >
                    <LogOut size={15} />
                    <span>Sign Out</span>
                  </button>
                </>
              ) : (
                <Link
                  to="/login"
                  onClick={() => setMobileMenuOpen(false)}
                  className="flex items-center justify-center rounded-full bg-[#FF640A] py-3 text-sm font-bold text-black hover:bg-[#E05200] transition-colors"
                >
                  Log In / Create Account
                </Link>
              )}
            </div>
          </div>
        )}
      </header>

      {/* Main Content Area */}
      <main className="w-full min-w-0 flex-1">{children}</main>

      {/* Global Interactive Elements */}
      <CartDrawer />
      <QuickViewModal />
      <ToastContainer />

      {/* Exact Crunchyroll Store Pure Black (#000000) Footer */}
      <footer className="mt-0 w-full bg-black text-white">
        <div className="mx-auto max-w-[1440px] px-4 py-16 sm:px-6 lg:px-10">
          <div className="grid grid-cols-1 gap-12 lg:grid-cols-[1.1fr_1.4fr] lg:gap-16">
            {/* Left: Mailing List Signup */}
            <div className="space-y-4">
              <h2 className="font-display text-[28px] font-bold leading-tight text-[#D4D4D8]">
                Join our mailing list
              </h2>
              <p className="max-w-md text-[14px] leading-relaxed text-[#D4D4D8]">
                Get early access to exclusive anime accessories, member-only drops, and official Tokyo studio releases.
              </p>
              <form onSubmit={handleSubscribe} className="flex flex-col sm:flex-row gap-3 pt-1 max-w-md">
                <input
                  type="email"
                  required
                  value={newsletterEmail}
                  onChange={(e) => setNewsletterEmail(e.target.value)}
                  placeholder="Enter your email address"
                  className="h-11 flex-1 rounded-full border border-white/20 bg-white/10 px-4 text-sm text-white placeholder:text-[#BBBBBB] outline-none focus:border-[#FF640A]"
                />
                <button
                  type="submit"
                  className="h-11 shrink-0 rounded-full bg-[#FF640A] px-7 text-[15px] font-bold text-black hover:bg-[#E05200] transition-colors"
                >
                  Subscribe
                </button>
              </form>
              <p className="text-[12px] leading-relaxed text-[#BBBBBB] max-w-md">
                By subscribing, you agree to receive store drop announcements and promotional offers. Unsubscribe anytime.
              </p>
            </div>

            {/* Right: 3-Column Navigation Grid (#FF640A headings, #FFFFFF links) */}
            <div className="grid grid-cols-2 gap-8 sm:grid-cols-3">
              <div className="space-y-3">
                <p className="font-display text-[14px] font-bold text-[#FF640A]">
                  Shop
                </p>
                <ul className="space-y-2.5 text-[14px] sm:text-[15px]">
                  <li><Link to="/shop" className="text-white hover:text-[#FF640A] transition-colors">Shop All</Link></li>
                  <li><Link to="/series" className="text-white hover:text-[#FF640A] transition-colors">The Drop / Series</Link></li>
                  <li><Link to="/categories" className="text-white hover:text-[#FF640A] transition-colors">Categories</Link></li>
                  <li><Link to="/brands" className="text-white hover:text-[#FF640A] transition-colors">Official Brands</Link></li>
                </ul>
              </div>

              <div className="space-y-3">
                <p className="font-display text-[14px] font-bold text-[#FF640A]">
                  Information
                </p>
                <ul className="space-y-2.5 text-[14px] sm:text-[15px]">
                  <li><Link to="/orders" className="text-white hover:text-[#FF640A] transition-colors">Order Status</Link></li>
                  <li><Link to="/wishlist" className="text-white hover:text-[#FF640A] transition-colors">Saved Wishlist</Link></li>
                  <li><Link to="/account" className="text-white hover:text-[#FF640A] transition-colors">My Account</Link></li>
                  <li><Link to="/cart" className="text-white hover:text-[#FF640A] transition-colors">Shopping Bag</Link></li>
                </ul>
              </div>

              <div className="space-y-3">
                <p className="font-display text-[14px] font-bold text-[#FF640A]">
                  About Anteiku
                </p>
                <ul className="space-y-2.5 text-[14px] sm:text-[15px]">
                  <li><Link to="/shop" className="text-white hover:text-[#FF640A] transition-colors">Licensed Collectibles</Link></li>
                  <li><Link to="/brands" className="text-white hover:text-[#FF640A] transition-colors">Studio Partners</Link></li>
                  <li><Link to="/series" className="text-white hover:text-[#FF640A] transition-colors">Anime Index</Link></li>
                </ul>
              </div>
            </div>
          </div>

          {/* Lower Watermark & Copyright */}
          <div className="mt-14 border-t border-white/15 pt-8 flex flex-col sm:flex-row items-center justify-between gap-4 text-[14px] text-[#D4D4D8]">
            <div className="flex items-center gap-2">
              <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#FF640A] text-white font-display font-bold text-xs">
                A
              </span>
              <span className="font-display text-lg font-bold tracking-tight text-[#FF640A]">
                anteiku
              </span>
              <span className="font-display text-sm font-bold text-white">store</span>
            </div>
            <p className="text-[13px] text-[#BBBBBB]">
              © {new Date().getFullYear()}, Anteiku Store. All rights reserved.
            </p>
          </div>
        </div>
      </footer>
    </div>
  );
}
