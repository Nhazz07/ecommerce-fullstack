/* eslint-disable react-refresh/only-export-components */
import {
    AlertCircle,
    ArrowLeft,
    ArrowRight,
    Check,
    Heart,
    Info,
    Minus,
    Package,
    Plus,
    RotateCcw,
    Search,
    ShieldCheck,
    ShoppingBag,
    SlidersHorizontal,
    Sparkles,
    Star,
    Trash2,
    Truck,
    X
} from "lucide-react";
import { useContext, useEffect, useMemo, useState } from "react";
import { Link, Navigate, useLocation, useNavigate, useParams, useSearchParams } from "react-router-dom";
import { messageFrom } from "../api/client";
import { accountApi, authApi, catalogueApi } from "../api/services";
import { money } from "../components/Layout";
import { ANTEIKU_FALLBACK_IMAGE, categoryFallbackImage, imageOf, ProductCard, ProductCardSkeleton, seriesFallbackImage } from "../components/ProductCard";
import { StoreContext } from "../context/StoreContext";
import { visibleShopProducts } from "../utils/productPrice";
import { fetchAnimeSeriesArtwork } from "../utils/animeArtwork";
import { QRCodeSVG } from "qrcode.react";
export const Button = ({ className = "", variant = "primary", ...props }) => {
  const base =
    "inline-flex items-center justify-center gap-2 rounded-full px-6 py-3 text-[15px] font-bold tracking-[-0.2px] transition-colors duration-150 disabled:cursor-not-allowed disabled:opacity-40 cursor-pointer";
  const styles = {
    primary:
      "border border-[#FF640A] bg-[#FF640A] text-black hover:bg-[#E05200] hover:border-[#E05200]",
    secondary:
      "border border-[#E5E2DA] bg-white text-black hover:border-[#FF640A] hover:text-[#FF640A] dark:border-[#2E313D] dark:bg-[#171920] dark:text-white dark:hover:border-[#FF640A]",
    outline:
      "border-2 border-[#FF640A] bg-transparent text-[#FF640A] hover:bg-[#FF640A] hover:text-black",
    dark:
      "border border-[#FF640A] bg-[#FF640A] text-black hover:bg-[#E05200]",
  };
  return <button className={`${base} ${styles[variant] || styles.primary} ${className}`} {...props} />;
};

export const Page = ({ eyebrow, title, subtitle, children, actions }) => (
  <section className="mx-auto w-full min-w-0 max-w-7xl px-4 py-8 sm:px-6 sm:py-12 lg:px-8 text-[#141519] dark:text-white">
    <div className="border-b border-[#E2E4E9] dark:border-[#23252B] pb-6 mb-8 flex flex-col sm:flex-row sm:items-end sm:justify-between gap-4">
      <div>
        {eyebrow && (
          <p className="text-[10px] font-extrabold uppercase tracking-[0.22em] text-[#F47521]">
            {eyebrow}
          </p>
        )}
        <h1 className="mt-1.5 text-2xl font-extrabold tracking-tight text-[#141519] dark:text-white sm:text-3xl md:text-4xl">
          {title}
        </h1>
        {subtitle && (
          <p className="mt-2 text-xs text-[#59595B] dark:text-[#A0A0A8] max-w-2xl leading-relaxed">
            {subtitle}
          </p>
        )}
      </div>
      {actions && <div className="shrink-0">{actions}</div>}
    </div>
    {children}
  </section>
);

export const Notice = ({ children, type = "error" }) => (
  <div
    role={type === "error" ? "alert" : "status"}
    className={`my-4 flex items-start gap-3 rounded border p-4 text-xs leading-relaxed ${
      type === "error"
        ? "border-[#E2E4E9] border-l-4 border-l-[#F47521] bg-[#F7F7F9] text-[#141519] dark:border-[#2E313A] dark:border-l-[#F47521] dark:bg-[#141519] dark:text-white"
        : "border-[#E2E4E9] border-l-4 border-l-[#2ABDBB] bg-[#F7F7F9] text-[#141519] dark:border-[#2E313A] dark:border-l-[#2ABDBB] dark:bg-[#141519] dark:text-[#D0D0D6]"
    }`}
  >
    <div className="mt-0.5 shrink-0 text-[#F47521]">
      {type === "error" ? <AlertCircle size={15} /> : <Info size={15} className="text-[#2ABDBB]" />}
    </div>
    <div className="min-w-0 flex-1">{children}</div>
  </div>
);

export const Loading = () => (
  <div className="mx-auto max-w-7xl px-4 py-20 text-center sm:px-6">
    <div className="inline-flex items-center gap-3 rounded border border-[#E2E4E9] bg-[#F7F7F9] px-6 py-4 text-xs font-extrabold uppercase tracking-[0.18em] text-[#141519] dark:border-[#23252B] dark:bg-[#141519] dark:text-white">
      <div className="h-2.5 w-2.5 rounded-full animate-ping bg-[#F47521]" />
      <span>Loading Anime Catalog…</span>
    </div>
  </div>
);

function useCatalogue() {
  const [state, setState] = useState({
    loading: true,
    error: "",
    products: [],
    categories: [],
    brands: [],
  });

  useEffect(() => {
    Promise.allSettled([
      catalogueApi.allProducts(100),
      catalogueApi.categories(),
      catalogueApi.brands(),
    ]).then(([products, categories, brands]) => {
      const failures = [products, categories, brands].filter((result) => result.status === "rejected");
      const uniqueErrors = [...new Set(failures.map((result) => messageFrom(result.reason)).filter(Boolean))];
      setState({
        loading: false,
        error: uniqueErrors.join(" "),
        products: products.status === "fulfilled" ? products.value || [] : [],
        categories: categories.status === "fulfilled" ? categories.value : [],
        brands: brands.status === "fulfilled" ? brands.value : [],
      });
    });
  }, []);

  const series = useMemo(() => {
    const map = new Map();
    state.products.forEach((p) => {
      if (p.seriesId != null && p.seriesName) {
        const key = String(p.seriesId);
        const cur = map.get(key) || { id: p.seriesId, name: p.seriesName, count: 0 };
        cur.count += 1;
        map.set(key, cur);
      }
    });
    return [...map.values()].sort((a, b) => a.name.localeCompare(b.name));
  }, [state.products]);

  return { ...state, series };
}

const toCartItem = (product, variant) => ({
  productId: product.id,
  variantId: variant.id,
  name: product.name,
  variantName: variant.name,
  price: Number(variant.price ?? product.price),
  image: imageOf(product),
  quantity: variant.selectedQuantity || 1,
});

/* =========================================================================
   1. HOME PAGE
   ========================================================================= */
export function HomePage() {
  const { products, categories, series, loading, error } = useCatalogue();
  const { addToCart } = useContext(StoreContext);
  const [picksOffset, setPicksOffset] = useState(0);
  const [arrivalsOffset, setArrivalsOffset] = useState(0);

  if (loading) {
    return (
      <div className="mx-auto max-w-7xl px-4 py-12 sm:px-6 lg:px-8">
        <div className="skeleton-shimmer h-64 sm:h-80 w-full rounded-2xl mb-10" />
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-5">
          {Array.from({ length: 5 }).map((_, i) => (
            <ProductCardSkeleton key={i} />
          ))}
        </div>
      </div>
    );
  }

  const pageSize = 5;
  const picksPool = products.slice(0, 25);
  const arrivalsPool = products.length > 25 ? products.slice(25, 50) : products.slice(0, 25);

  const visiblePicks = picksPool.slice(picksOffset, picksOffset + pageSize);
  const visibleArrivals = arrivalsPool.slice(arrivalsOffset, arrivalsOffset + pageSize);

  const nextPicks = () =>
    setPicksOffset((prev) => (prev + pageSize < picksPool.length ? prev + pageSize : 0));
  const prevPicks = () =>
    setPicksOffset((prev) =>
      prev - pageSize >= 0 ? prev - pageSize : Math.max(0, Math.floor((picksPool.length - 1) / pageSize) * pageSize)
    );

  const nextArrivals = () =>
    setArrivalsOffset((prev) => (prev + pageSize < arrivalsPool.length ? prev + pageSize : 0));
  const prevArrivals = () =>
    setArrivalsOffset((prev) =>
      prev - pageSize >= 0 ? prev - pageSize : Math.max(0, Math.floor((arrivalsPool.length - 1) / pageSize) * pageSize)
    );

  return (
    <div className="w-full">
      {/* SECTION 1: #F7F3E7 Warm Taupe Bleed — Hero Banner + Member Picks Carousel */}
      <section className="w-full bg-[#F7F3E7] dark:bg-[#0D0E12] pt-5 pb-14 transition-colors duration-200">
        <div className="mx-auto max-w-[1440px] px-4 sm:px-6 lg:px-10 space-y-12">
          {/* Rounded 8px Hero Banner — Split editorial layout so full statue fits uncropped */}
          <div className="relative overflow-hidden rounded-[8px] bg-[#0B0C10] min-h-[360px] sm:min-h-[420px] lg:min-h-[480px] grid grid-cols-1 lg:grid-cols-12 items-center">
            {/* Subtle ambient studio glow behind the statue */}
            <div
              className="pointer-events-none absolute inset-0"
              style={{
                background:
                  "radial-gradient(circle at 75% 50%, rgba(255,100,10,0.22) 0%, rgba(20,21,25,0.4) 45%, rgba(11,12,16,0.96) 80%)",
              }}
            />

            <div className="relative z-10 lg:col-span-7 p-6 sm:p-10 lg:p-14 space-y-4">
              <span className="inline-flex items-center gap-1.5 rounded-[8px] bg-black/80 border border-white/10 px-3 py-1.5 text-[11px] font-bold uppercase tracking-[0.4px] text-[#FF640A]">
                <Sparkles size={12} />
                <span>Exclusive Anime Figures &amp; Statues Drop</span>
              </span>

              <h1
                className="font-display text-4xl sm:text-5xl lg:text-[58px] font-bold leading-[0.95] tracking-[-0.03em] text-white"
                style={{ textShadow: "0 0 25px rgba(0,0,0,0.24)" }}
              >
                Official Bleach, Hunter x Hunter &amp; Attack on Titan statues.
              </h1>

              <p className="text-sm sm:text-base text-white/80 max-w-lg leading-relaxed">
                Shop collector-grade resin dioramas, 1/6 scale statues, Nendoroids, and Look Up chibi figures from your favorite anime arcs.
              </p>

              <div className="flex flex-wrap items-center gap-3 pt-2">
                <Link
                  to="/shop"
                  className="inline-flex items-center gap-2 rounded-full bg-[#FF640A] px-8 py-3.5 font-display text-[18px] sm:text-[20px] font-bold leading-[1.2] tracking-[-0.2px] text-black hover:bg-[#E05200] transition-colors"
                >
                  <span>Shop Now</span>
                </Link>
                <Link
                  to="/series"
                  className="inline-flex items-center gap-2 rounded-full bg-white px-7 py-3.5 text-[16px] font-bold text-black hover:bg-[#F2F2F2] transition-colors"
                >
                  <span>Browse Series</span>
                </Link>
              </div>
            </div>

            <div className="relative z-10 lg:col-span-5 flex h-[260px] sm:h-[340px] lg:h-[460px] w-full items-center justify-center p-4 lg:p-6">
              <img
                src="/images/products/aot-eren-attack-titan-diorama.png"
                alt="Attack on Titan - Eren Yeager Attack Titan Shiganshina Statue"
                className="h-full w-full object-contain drop-shadow-[0_18px_36px_rgba(0,0,0,0.75)]"
              />
            </div>
          </div>

          {/* Member Picks Carousel */}
          <div>
            <div className="mb-5 flex items-baseline justify-between">
              <h2 className="font-display text-[24px] font-bold leading-[0.9] tracking-[-0.912px] text-black dark:text-white">
                Member Picks.
              </h2>
              <span className="font-mono text-xs text-[#8E8774]">
                {picksPool.length > 0 ? `${picksOffset + 1}–${Math.min(picksOffset + pageSize, picksPool.length)} / ${picksPool.length}` : ""}
              </span>
            </div>

            {error && <Notice>{error}</Notice>}

            <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-5">
              {visiblePicks.map((p) => (
                <ProductCard
                  key={p.id}
                  product={p}
                  onAdd={(prod, variant) => addToCart(toCartItem(prod, variant))}
                />
              ))}
            </div>

            <div className="mt-6 flex items-center justify-between gap-4">
              <div className="hidden sm:flex items-center gap-1.5">
                {Array.from({ length: Math.ceil(picksPool.length / pageSize) }).map((_, i) => (
                  <button
                    key={i}
                    type="button"
                    aria-label={`Go to page ${i + 1}`}
                    onClick={() => setPicksOffset(i * pageSize)}
                    className={`h-1.5 rounded-full transition-all ${
                      picksOffset === i * pageSize
                        ? "w-8 bg-[#FF640A]"
                        : "w-2 bg-[#D8D8D8] hover:bg-[#FF640A]/50 dark:bg-[#2E313D]"
                    }`}
                  />
                ))}
              </div>

              <div className="ml-auto flex items-center gap-2.5">
                <button
                  type="button"
                  onClick={prevPicks}
                  aria-label="Previous member picks"
                  className="flex h-10 w-10 items-center justify-center rounded-full border-2 border-[#FF640A] bg-transparent text-[#FF640A] hover:bg-[#FF640A] hover:text-black transition-colors"
                >
                  <ArrowLeft size={17} strokeWidth={2.3} />
                </button>
                <button
                  type="button"
                  onClick={nextPicks}
                  aria-label="Next member picks"
                  className="flex h-10 w-10 items-center justify-center rounded-full border-2 border-[#FF640A] bg-transparent text-[#FF640A] hover:bg-[#FF640A] hover:text-black transition-colors"
                >
                  <ArrowRight size={17} strokeWidth={2.3} />
                </button>
                <Link
                  to="/shop"
                  className="inline-flex h-10 items-center justify-center rounded-full bg-[#FF640A] px-7 text-[16px] font-bold tracking-[-0.2px] text-black hover:bg-[#E05200] transition-colors"
                >
                  Shop All
                </Link>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* SECTION 2: #CDEAF5 Light-Blue Bleed — Crunchyroll BrandPromo 2-Column Editorial Cards */}
      <section className="w-full bg-[#CDEAF5] dark:bg-[#111924] py-16 transition-colors duration-200">
        <div className="mx-auto max-w-[1440px] px-4 sm:px-6 lg:px-10">
          <h2 className="text-center font-display text-3xl sm:text-[48px] font-bold leading-[0.9] tracking-[-1.824px] text-black dark:text-white mb-10">
            Finish your anime haul.
          </h2>

          <div className="grid grid-cols-1 gap-6 md:grid-cols-2">
            {[
              {
                title: "Bleach & Attack on Titan Scale Statues.",
                img: "/images/products/bleach-mugetsu-ichigo.jpg",
                to: "/shop",
              },
              {
                title: "Hunter x Hunter Chibi & Nendoroid Drops.",
                img: "/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg",
                to: "/categories",
              },
            ].map((card) => (
              <div
                key={card.title}
                className="group relative flex min-h-[360px] sm:min-h-[420px] items-end justify-center overflow-hidden rounded-[24px] bg-[#0B0C10] p-8 text-center"
              >
                <img
                  src={card.img}
                  alt={card.title}
                  loading="lazy"
                  className="absolute inset-0 h-full w-full object-contain p-4 pb-20 transition-transform duration-500 group-hover:scale-105"
                />
                <div
                  className="absolute inset-0"
                  style={{
                    background:
                      "linear-gradient(180deg, transparent 35%, rgba(0,0,0,0.82) 100%)",
                  }}
                />
                <div className="relative z-10 flex flex-col items-center gap-4 max-w-md">
                  <h3 className="font-display text-2xl sm:text-[28px] font-bold leading-[1.05] text-white">
                    {card.title}
                  </h3>
                  <Link
                    to={card.to}
                    className="inline-flex items-center justify-center rounded-full bg-white px-7 py-2.5 text-[16px] font-bold text-black hover:bg-[#FF640A] transition-colors"
                  >
                    Shop Now
                  </Link>
                </div>
              </div>
            ))}
          </div>

          <div className="mt-10 flex justify-center">
            <Link
              to="/shop"
              className="inline-flex h-11 items-center justify-center rounded-full bg-[#FF640A] px-9 text-[16px] font-bold tracking-[-0.2px] text-black hover:bg-[#E05200] transition-colors"
            >
              Shop All
            </Link>
          </div>
        </div>
      </section>

      {/* SECTION 3: #F2F2F2 Neutral Bleed — ShoppableMedia + Build Your Anime Essentials Carousel */}
      <section className="w-full bg-[#F2F2F2] dark:bg-[#121318] py-16 transition-colors duration-200">
        <div className="mx-auto max-w-[1440px] px-4 sm:px-6 lg:px-10 space-y-10">
          <div className="flex flex-col items-center text-center space-y-4">
            <span className="inline-flex items-center rounded-[8px] bg-black px-3.5 py-1.5 text-[12px] font-bold uppercase tracking-[0.4px] text-[#FF640A]">
              ANTEIKU COLLECTION
            </span>
            <h2 className="font-display text-4xl sm:text-[56px] font-bold leading-[0.9] tracking-[-1.8px] text-black dark:text-white">
              Shop your favorites.
            </h2>
          </div>

          {/* Categories Strip */}
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">
            {categories.slice(0, 8).map((cat) => (
              <Link
                key={cat.id}
                to={`/shop?category=${cat.id}`}
                className="group relative aspect-[16/10] overflow-hidden rounded-[12px] bg-black"
              >
                <img
                  src={
                    cat.imageUrl && !cat.imageUrl.startsWith("data:image/svg+xml")
                      ? cat.imageUrl
                      : categoryFallbackImage(cat.name)
                  }
                  alt={cat.name}
                  loading="lazy"
                  className="h-full w-full object-cover opacity-85 transition-transform duration-500 group-hover:scale-105"
                  onError={(e) => {
                    e.currentTarget.src = categoryFallbackImage(cat.name);
                  }}
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/85 via-black/20 to-transparent" />
                <div className="absolute inset-x-0 bottom-0 p-4">
                  <h3 className="font-display text-sm sm:text-base font-bold text-white group-hover:text-[#FF640A] transition-colors">
                    {cat.name}
                  </h3>
                </div>
              </Link>
            ))}
          </div>

          {/* Build Your Anime Essentials Carousel */}
          <div className="pt-4">
            <div className="mb-5 flex items-baseline justify-between">
              <h2 className="font-display text-[24px] font-bold leading-[0.9] tracking-[-0.912px] text-black dark:text-white">
                Build your anime essentials.
              </h2>
              <span className="font-mono text-xs text-[#8E8774]">
                {arrivalsPool.length > 0 ? `${arrivalsOffset + 1}–${Math.min(arrivalsOffset + pageSize, arrivalsPool.length)} / ${arrivalsPool.length}` : ""}
              </span>
            </div>

            <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-5">
              {visibleArrivals.map((p) => (
                <ProductCard
                  key={p.id}
                  product={p}
                  onAdd={(prod, variant) => addToCart(toCartItem(prod, variant))}
                />
              ))}
            </div>

            <div className="mt-6 flex items-center justify-between gap-4">
              <div className="hidden sm:flex items-center gap-1.5">
                {Array.from({ length: Math.ceil(arrivalsPool.length / pageSize) }).map((_, i) => (
                  <button
                    key={i}
                    type="button"
                    aria-label={`Go to essentials page ${i + 1}`}
                    onClick={() => setArrivalsOffset(i * pageSize)}
                    className={`h-1.5 rounded-full transition-all ${
                      arrivalsOffset === i * pageSize
                        ? "w-8 bg-[#FF640A]"
                        : "w-2 bg-[#D8D8D8] hover:bg-[#FF640A]/50 dark:bg-[#2E313D]"
                    }`}
                  />
                ))}
              </div>

              <div className="ml-auto flex items-center gap-2.5">
                <button
                  type="button"
                  onClick={prevArrivals}
                  aria-label="Previous anime essentials"
                  className="flex h-10 w-10 items-center justify-center rounded-full border-2 border-[#FF640A] bg-transparent text-[#FF640A] hover:bg-[#FF640A] hover:text-black transition-colors"
                >
                  <ArrowLeft size={17} strokeWidth={2.3} />
                </button>
                <button
                  type="button"
                  onClick={nextArrivals}
                  aria-label="Next anime essentials"
                  className="flex h-10 w-10 items-center justify-center rounded-full border-2 border-[#FF640A] bg-transparent text-[#FF640A] hover:bg-[#FF640A] hover:text-black transition-colors"
                >
                  <ArrowRight size={17} strokeWidth={2.3} />
                </button>
                <Link
                  to="/shop"
                  className="inline-flex h-10 items-center justify-center rounded-full bg-[#FF640A] px-7 text-[16px] font-bold tracking-[-0.2px] text-black hover:bg-[#E05200] transition-colors"
                >
                  Shop Now
                </Link>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* SECTION 4: #ECE1C2 Warm Taupe-300 Bleed — Series Spotlight ("Get a closer look.") */}
      <section className="w-full bg-[#ECE1C2] dark:bg-[#171510] py-16 transition-colors duration-200">
        <div className="mx-auto max-w-[1440px] px-4 sm:px-6 lg:px-10">
          <h2 className="text-center font-display text-3xl sm:text-[48px] font-bold leading-[0.9] tracking-[-1.824px] text-black dark:text-white mb-10">
            Get a closer look.
          </h2>

          <div className="grid grid-cols-1 gap-6 md:grid-cols-2">
            {[
              {
                title: "Attack on Titan Diorama Series",
                img: "/images/products/aot-levi-vs-beast-titan.jpg",
                to: (() => {
                  const s = series.find((entry) => entry.name.toLowerCase().includes("attack on titan"));
                  return s ? `/series/${s.id}` : "/series";
                })(),
              },
              {
                title: "Bleach & Hunter x Hunter Statues",
                img: "/images/products/bleach-vasto-lorde-ichigo.jpg",
                to: (() => {
                  const s = series.find((entry) => entry.name.toLowerCase().includes("bleach"));
                  return s ? `/series/${s.id}` : "/series";
                })(),
              },
            ].map((spot) => (
              <div
                key={spot.title}
                className="group relative flex min-h-[340px] sm:min-h-[400px] items-end justify-center overflow-hidden rounded-[24px] bg-[#0B0C10] p-8 text-center"
              >
                <img
                  src={spot.img}
                  alt={spot.title}
                  loading="lazy"
                  className="absolute inset-0 h-full w-full object-contain p-4 pb-20 transition-transform duration-500 group-hover:scale-105"
                />
                <div
                  className="absolute inset-0"
                  style={{
                    background:
                      "linear-gradient(180deg, transparent 40%, rgba(0,0,0,0.82) 100%)",
                  }}
                />
                <div className="relative z-10 flex flex-col items-center gap-4">
                  <h3 className="font-display text-2xl sm:text-[30px] font-bold leading-[1.05] text-white">
                    {spot.title}
                  </h3>
                  <Link
                    to={spot.to}
                    className="inline-flex items-center justify-center rounded-full bg-white px-7 py-2.5 text-[16px] font-bold text-black hover:bg-[#FF640A] transition-colors"
                  >
                    Shop Now
                  </Link>
                </div>
              </div>
            ))}
          </div>

          <div className="mt-10 flex justify-center">
            <Link
              to="/series"
              className="inline-flex h-11 items-center justify-center rounded-full bg-[#FF640A] px-9 text-[16px] font-bold tracking-[-0.2px] text-black hover:bg-[#E05200] transition-colors"
            >
              Explore All Series
            </Link>
          </div>
        </div>
      </section>
    </div>
  );
}

/* =========================================================================
   2. SHOP PAGE (Comprehensive Filters, Search, Series, Price Range, Sorting)
   ========================================================================= */
export function ShopPage() {
  const { products, categories, brands, series, loading, error } = useCatalogue();
  const { addToCart } = useContext(StoreContext);
  const [params, setParams] = useSearchParams();
  const [mobileFiltersOpen, setMobileFiltersOpen] = useState(false);
  const [currentPage, setCurrentPage] = useState(1);
  const pageSize = 12;

  const q = params.get("q") || "";
  const category = params.get("category") || "";
  const brand = params.get("brand") || "";
  const seriesParam = params.get("series") || "";
  const minPrice = params.get("minPrice") || "";
  const maxPrice = params.get("maxPrice") || "";
  const inStock = params.get("inStock") === "true";
  const sort = params.get("sort") || "featured";

  // Reset page when filters change
  useEffect(() => {
    setCurrentPage(1);
  }, [q, category, brand, seriesParam, minPrice, maxPrice, inStock, sort]);

  const update = (key, value) => {
    const next = new URLSearchParams(params);
    if (value !== "" && value !== null && value !== undefined && value !== false) {
      next.set(key, String(value));
    } else {
      next.delete(key);
    }
    setParams(next);
  };

  const removeFilter = (...keys) => {
    const next = new URLSearchParams(params);
    keys.forEach((k) => next.delete(k));
    setParams(next);
  };

  const clearAllFilters = () => {
    setParams({});
  };

  const activeFiltersCount = [
    Boolean(q),
    Boolean(category),
    Boolean(brand),
    Boolean(seriesParam),
    Boolean(minPrice || maxPrice),
    Boolean(inStock),
  ].filter(Boolean).length;

  const shown = useMemo(
    () =>
      visibleShopProducts(products, {
        query: q,
        category,
        brand,
        series: seriesParam,
        minPrice,
        maxPrice,
        inStockOnly: inStock,
        sort,
      }),
    [products, q, category, brand, seriesParam, minPrice, maxPrice, inStock, sort]
  );

  const totalPages = Math.ceil(shown.length / pageSize) || 1;
  const paginatedProducts = useMemo(() => {
    const start = (currentPage - 1) * pageSize;
    return shown.slice(start, start + pageSize);
  }, [shown, currentPage, pageSize]);

  const categoryName = categories.find((c) => String(c.id) === category)?.name;
  const brandName = brands.find((b) => String(b.id) === brand)?.name;
  const seriesName = series.find((s) => String(s.id) === seriesParam)?.name;

  const filterSidebar = (
    <aside className="space-y-6 text-xs">
      {/* Search Filter */}
      <div className="space-y-2">
        <label htmlFor="shop-search-input" className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
          Search Products
        </label>
        <div className="relative">
          <input
            id="shop-search-input"
            type="text"
            value={q}
            onChange={(e) => update("q", e.target.value)}
            placeholder="Search figures, titles..."
            className="field pr-8 text-xs"
          />
          {q && (
            <button
              type="button"
              onClick={() => update("q", "")}
              className="absolute right-2.5 top-1/2 -translate-y-1/2 text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
            >
              <X size={14} />
            </button>
          )}
        </div>
      </div>

      {/* Category Filter */}
      <div className="space-y-2 border-t border-zinc-200 dark:border-zinc-800 pt-5">
        <label htmlFor="shop-category-select" className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
          Category
        </label>
        <select
          id="shop-category-select"
          value={category}
          onChange={(e) => update("category", e.target.value)}
          className="field text-xs"
        >
          <option value="">All Categories ({categories.length})</option>
          {categories.map((c) => (
            <option key={c.id} value={c.id}>
              {c.name}
            </option>
          ))}
        </select>
      </div>

      {/* Brand / Studio Filter */}
      <div className="space-y-2 border-t border-zinc-200 dark:border-zinc-800 pt-5">
        <label htmlFor="shop-brand-select" className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
          Brand / Studio
        </label>
        <select
          id="shop-brand-select"
          value={brand}
          onChange={(e) => update("brand", e.target.value)}
          className="field text-xs"
        >
          <option value="">All Brands ({brands.length})</option>
          {brands.map((b) => (
            <option key={b.id} value={b.id}>
              {b.name}
            </option>
          ))}
        </select>
      </div>

      {/* Series Filter */}
      {series.length > 0 && (
        <div className="space-y-2 border-t border-zinc-200 dark:border-zinc-800 pt-5">
          <label htmlFor="shop-series-select" className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
            Anime Series
          </label>
          <select
            id="shop-series-select"
            value={seriesParam}
            onChange={(e) => update("series", e.target.value)}
            className="field text-xs"
          >
            <option value="">All Anime Series ({series.length})</option>
            {series.map((s) => (
              <option key={s.id} value={s.id}>
                {s.name} ({s.count})
              </option>
            ))}
          </select>
        </div>
      )}

      {/* Price Range Filter */}
      <div className="space-y-3 border-t border-zinc-200 dark:border-zinc-800 pt-5">
        <span className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
          Price Range (USD)
        </span>
        <div className="grid grid-cols-2 gap-2">
          <label className="block">
            <span className="sr-only">Minimum price</span>
            <input
              type="number"
              min="0"
              placeholder="Min ($)"
              value={minPrice}
              onChange={(e) => update("minPrice", e.target.value)}
              className="field text-xs"
            />
          </label>
          <label className="block">
            <span className="sr-only">Maximum price</span>
            <input
              type="number"
              min="0"
              placeholder="Max ($)"
              value={maxPrice}
              onChange={(e) => update("maxPrice", e.target.value)}
              className="field text-xs"
            />
          </label>
        </div>

        {/* Quick price presets */}
        <div className="flex flex-wrap gap-1.5 pt-1">
          {[
            { label: "< $50", max: "50", min: "" },
            { label: "$50 – $150", min: "50", max: "150" },
            { label: "$150 – $300", min: "150", max: "300" },
            { label: "$300+", min: "300", max: "" },
          ].map((preset) => (
            <button
              key={preset.label}
              type="button"
              onClick={() => {
                const next = new URLSearchParams(params);
                if (preset.min) next.set("minPrice", preset.min);
                else next.delete("minPrice");
                if (preset.max) next.set("maxPrice", preset.max);
                else next.delete("maxPrice");
                setParams(next);
              }}
              className="border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-[10px] font-semibold text-zinc-950 hover:border-zinc-950 hover:bg-white dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-200 dark:hover:border-zinc-200 dark:hover:bg-zinc-950 transition-colors"
            >
              {preset.label}
            </button>
          ))}
        </div>
      </div>

      {/* In-Stock Only Toggle */}
      <div className="border-t border-zinc-200 dark:border-zinc-800 pt-5">
        <label className="flex items-center gap-2.5 cursor-pointer">
          <input
            type="checkbox"
            checked={inStock}
            onChange={(e) => update("inStock", e.target.checked)}
            className="accent-zinc-950 dark:accent-white h-4 w-4"
          />
          <span className="text-xs text-zinc-950 dark:text-zinc-100 font-semibold">In-Stock Only</span>
        </label>
      </div>

      {/* Clear Filters Button */}
      {activeFiltersCount > 0 && (
        <button
          type="button"
          onClick={clearAllFilters}
          className="flex items-center gap-2 text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white hover:underline pt-2"
        >
          <RotateCcw size={13} />
          <span>Reset All Filters</span>
        </button>
      )}
    </aside>
  );

  return (
    <Page
      eyebrow="Catalogue"
      title="All Products"
      subtitle="Curated official anime figures, collectables, and artefacts from Tokyo studios."
    >
      {/* Top Filter and Sort Controls Bar */}
      <div className="flex flex-col gap-4 border-b border-zinc-200 dark:border-zinc-800 pb-5 sm:flex-row sm:items-center sm:justify-between">
        <div className="flex items-center gap-3">
          <span className="text-xs font-semibold tracking-wider text-zinc-500 dark:text-zinc-400">
            {loading ? "Loading..." : `Showing ${shown.length} ${shown.length === 1 ? "product" : "products"}`}
          </span>

          {activeFiltersCount > 0 && (
            <span className="inline-flex items-center px-2 py-0.5 text-[9px] font-bold uppercase tracking-widest bg-zinc-950 text-white dark:bg-white dark:text-zinc-950">
              {activeFiltersCount} Active {activeFiltersCount === 1 ? "Filter" : "Filters"}
            </span>
          )}
        </div>

        <div className="flex items-center gap-3">
          {/* Mobile Filter Toggle */}
          <button
            type="button"
            onClick={() => setMobileFiltersOpen(true)}
            className="flex items-center gap-2 border border-zinc-200 bg-white px-4 py-2 text-xs font-bold uppercase tracking-wider text-zinc-950 lg:hidden hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:hover:border-zinc-200"
          >
            <SlidersHorizontal size={14} />
            <span>Filter</span>
            {activeFiltersCount > 0 && (
              <span className="flex h-4 w-4 items-center justify-center bg-zinc-950 text-[9px] font-bold text-white dark:bg-white dark:text-zinc-950">
                {activeFiltersCount}
              </span>
            )}
          </button>

          {/* Sort Selector */}
          <div className="flex items-center gap-2">
            <label htmlFor="shop-sort-select" className="text-xs text-zinc-500 dark:text-zinc-400 hidden sm:inline">
              Sort by:
            </label>
            <select
              id="shop-sort-select"
              value={sort}
              onChange={(e) => update("sort", e.target.value)}
              className="border border-zinc-200 bg-white px-3 py-2 text-xs font-semibold text-zinc-950 outline-none focus:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:focus:border-white"
            >
              <option value="featured">Featured Collection</option>
              <option value="newest">New Arrivals</option>
              <option value="price-low">Price: Low to High</option>
              <option value="price-high">Price: High to Low</option>
              <option value="name">Title: A – Z</option>
              <option value="name-desc">Title: Z – A</option>
            </select>
          </div>
        </div>
      </div>

      {/* Active Filter Chips */}
      {activeFiltersCount > 0 && (
        <div className="flex flex-wrap items-center gap-2 py-3 border-b border-zinc-200 dark:border-zinc-800">
          <span className="text-[10px] font-bold uppercase tracking-widest text-zinc-500 dark:text-zinc-400 mr-1">
            Active Filters:
          </span>

          {q && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>Query: “{q}”</span>
              <button
                type="button"
                onClick={() => removeFilter("q")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          {category && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>Category: {categoryName || category}</span>
              <button
                type="button"
                onClick={() => removeFilter("category")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          {brand && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>Brand: {brandName || brand}</span>
              <button
                type="button"
                onClick={() => removeFilter("brand")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          {seriesParam && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>Series: {seriesName || seriesParam}</span>
              <button
                type="button"
                onClick={() => removeFilter("series")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          {(minPrice || maxPrice) && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>
                Price: {minPrice ? `$${minPrice}` : "$0"} – {maxPrice ? `$${maxPrice}` : "∞"}
              </span>
              <button
                type="button"
                onClick={() => removeFilter("minPrice", "maxPrice")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          {inStock && (
            <span className="inline-flex items-center gap-1.5 border border-zinc-200 bg-zinc-50 px-2.5 py-1 text-xs text-zinc-950 dark:border-zinc-800 dark:bg-zinc-900 dark:text-zinc-100">
              <span>In-Stock Only</span>
              <button
                type="button"
                onClick={() => removeFilter("inStock")}
                className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white"
              >
                <X size={12} />
              </button>
            </span>
          )}

          <button
            type="button"
            onClick={clearAllFilters}
            className="text-[11px] font-bold text-zinc-950 dark:text-white hover:underline ml-2"
          >
            Clear all
          </button>
        </div>
      )}

      {error && <Notice>{error}</Notice>}

      {/* Mobile Filters Slide-over / Modal */}
      {mobileFiltersOpen && (
        <div className="fixed inset-0 z-50 overflow-hidden lg:hidden" role="dialog" aria-modal="true" aria-label="Filters">
          <div
            className="fixed inset-0 bg-black/60 backdrop-blur-[2px] transition-opacity"
            onClick={() => setMobileFiltersOpen(false)}
          />
          <div className="fixed inset-y-0 right-0 flex max-w-full pl-10">
            <div className="w-screen max-w-xs border-l border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-6 flex flex-col justify-between overflow-y-auto">
              <div>
                <div className="flex items-center justify-between border-b border-zinc-200 dark:border-zinc-800 pb-4 mb-6">
                  <h3 className="text-base font-bold text-zinc-950 dark:text-white">
                    Filter Products
                  </h3>
                  <button
                    type="button"
                    onClick={() => setMobileFiltersOpen(false)}
                    className="text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white p-1"
                  >
                    <X size={20} />
                  </button>
                </div>
                {filterSidebar}
              </div>

              <div className="pt-6 border-t border-zinc-200 dark:border-zinc-800 mt-6 space-y-2">
                <Button
                  onClick={() => setMobileFiltersOpen(false)}
                  className="w-full"
                >
                  View {shown.length} Results
                </Button>
                {activeFiltersCount > 0 && (
                  <button
                    type="button"
                    onClick={clearAllFilters}
                    className="w-full text-center text-xs font-semibold text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white py-2"
                  >
                    Reset Filters
                  </button>
                )}
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Main Grid Section */}
      <div className="mt-8 grid gap-10 lg:grid-cols-[240px_1fr]">
        {/* Desktop Sidebar */}
        <div className="hidden lg:block border-r border-zinc-200 dark:border-zinc-800 pr-8">
          {filterSidebar}
        </div>

        {/* Product Grid */}
        <div>
          {loading ? (
            <div className="grid grid-cols-2 gap-x-4 gap-y-9 sm:grid-cols-3">
              {Array.from({ length: 9 }).map((_, i) => (
                <ProductCardSkeleton key={i} />
              ))}
            </div>
          ) : paginatedProducts.length ? (
            <div className="space-y-12">
              <div className="grid grid-cols-2 gap-x-4 gap-y-9 sm:grid-cols-3">
                {paginatedProducts.map((p) => (
                  <ProductCard
                    key={p.id}
                    product={p}
                    onAdd={(prod, variant) => addToCart(toCartItem(prod, variant))}
                  />
                ))}
              </div>

              {/* Minimalist Pagination */}
              {totalPages > 1 && (
                <div className="flex items-center justify-between border-t border-zinc-200 dark:border-zinc-800 pt-6">
                  <button
                    type="button"
                    disabled={currentPage === 1}
                    onClick={() => {
                      setCurrentPage((p) => Math.max(1, p - 1));
                      window.scrollTo({ top: 0, behavior: "smooth" });
                    }}
                    className="border border-zinc-200 bg-white px-4 py-2 text-xs font-bold uppercase tracking-wider text-zinc-950 hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:hover:border-zinc-200 disabled:opacity-30 disabled:pointer-events-none transition-colors"
                  >
                    ← Previous
                  </button>

                  <div className="flex items-center gap-1.5">
                    {Array.from({ length: totalPages }, (_, i) => i + 1).map((num) => (
                      <button
                        key={num}
                        type="button"
                        onClick={() => {
                          setCurrentPage(num);
                          window.scrollTo({ top: 0, behavior: "smooth" });
                        }}
                        className={`h-8 w-8 text-xs font-bold transition-colors ${
                          currentPage === num
                            ? "bg-zinc-950 text-white dark:bg-white dark:text-zinc-950"
                            : "border border-zinc-200 bg-white text-zinc-950 hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-zinc-200 dark:hover:border-zinc-200"
                        }`}
                      >
                        {num}
                      </button>
                    ))}
                  </div>

                  <button
                    type="button"
                    disabled={currentPage === totalPages}
                    onClick={() => {
                      setCurrentPage((p) => Math.min(totalPages, p + 1));
                      window.scrollTo({ top: 0, behavior: "smooth" });
                    }}
                    className="border border-zinc-200 bg-white px-4 py-2 text-xs font-bold uppercase tracking-wider text-zinc-950 hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:hover:border-zinc-200 disabled:opacity-30 disabled:pointer-events-none transition-colors"
                  >
                    Next →
                  </button>
                </div>
              )}
            </div>
          ) : (
            <div className="flex flex-col items-center justify-center border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-12 text-center my-8">
              <div className="flex h-14 w-14 items-center justify-center border border-zinc-950 bg-white text-zinc-950 dark:border-white dark:bg-zinc-950 dark:text-white">
                <Search size={22} />
              </div>
              <h3 className="mt-4 text-base font-bold text-zinc-950 dark:text-white">
                No Products Found
              </h3>
              <p className="mt-2 max-w-sm text-xs leading-relaxed text-zinc-500 dark:text-zinc-400">
                No items match your active filters or search terms. Try broadening your criteria or clearing filters.
              </p>
              <button
                type="button"
                onClick={clearAllFilters}
                className="mt-6 border border-zinc-950 bg-zinc-950 px-6 py-2.5 text-xs font-bold uppercase tracking-widest text-white hover:bg-zinc-800 dark:border-white dark:bg-white dark:text-zinc-950 dark:hover:bg-zinc-200 transition-colors"
              >
                Reset All Filters
              </button>
            </div>
          )}
        </div>
      </div>
    </Page>
  );
}

/* =========================================================================
   3. PRODUCT DETAIL PAGE (Gallery, Accordions, Reviews)
   ========================================================================= */
export function ProductPage() {
  const { id } = useParams();
  const { addToCart, user, wishlists, isWishlisted, addWishlistProduct, removeWishlistProduct, showToast } =
    useContext(StoreContext);
  const navigate = useNavigate();

  const [product, setProduct] = useState(null);
  const [error, setError] = useState("");
  const [wishMessage, setWishMessage] = useState("");
  const [wishBusy, setWishBusy] = useState(false);
  const [selected, setSelected] = useState(null);
  const [index, setIndex] = useState(0);
  const [quantity, setQuantity] = useState(1);
  const [added, setAdded] = useState(false);
  const [related, setRelated] = useState([]);

  useEffect(() => {
    catalogueApi
      .product(id)
      .then((result) => {
        setProduct(result);
        setSelected(result.productVariants?.[0] || null);
        setIndex(0);
      })
      .catch((loadError) => setError(messageFrom(loadError)));
  }, [id]);

  useEffect(() => {
    if (product) {
      if (product.seriesId) {
        catalogueApi.productsForSeries(product.seriesId).then((items) => {
          setRelated((items || []).filter((p) => String(p.id) !== String(product.id)).slice(0, 4));
        }).catch(() => {});
      } else {
        catalogueApi.products(0, 8).then((res) => {
          const list = res?.content || [];
          setRelated(list.filter((p) => String(p.id) !== String(product.id)).slice(0, 4));
        }).catch(() => {});
      }
    }
  }, [product]);

  if (error) {
    return (
      <Page eyebrow="Catalogue" title="Product Notice">
        <Notice>{error}</Notice>
        <Link to="/shop" className="mt-4 inline-block text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white underline">
          ← Return to All Products
        </Link>
      </Page>
    );
  }

  if (!product) return <Loading />;

  const wished = isWishlisted(product.id);

  const save = async () => {
    if (!user) {
      navigate(`/login?returnTo=${encodeURIComponent(`/product/${id}`)}`, {
        state: { notice: "Sign in to save products to your wishlist." },
      });
      return;
    }
    if (wishBusy) return;
    setWishBusy(true);
    setWishMessage("");
    try {
      if (wished) {
        const list = wishlists?.find((entry) =>
          (entry.productIds || []).some((productId) => String(productId) === String(product.id))
        );
        if (!list) throw new Error("Your wishlist is still loading. Please try again shortly.");
        await removeWishlistProduct(list.id, product.id);
        const msg = "Removed from wishlist.";
        setWishMessage(msg);
        showToast(product.name, "info", "Removed from Wishlist");
      } else {
        const result = await addWishlistProduct(product.id);
        const msg = result.alreadySaved ? "Already in wishlist." : "Saved to wishlist.";
        setWishMessage(msg);
        showToast(product.name, "success", result.alreadySaved ? "Already in Wishlist" : "Saved to Wishlist");
      }
    } catch (saveError) {
      setWishMessage(messageFrom(saveError));
    } finally {
      setWishBusy(false);
    }
  };

  const fallbackImg = categoryFallbackImage(product);
  const rawImages = product.productImages?.filter(
    (img) => img.imageUrl && !img.imageUrl.startsWith("data:image/svg+xml")
  );
  const images = rawImages?.length
    ? rawImages
    : [{ imageUrl: imageOf(product), altText: product.name }];

  const unavailable = product.status !== "ACTIVE" || (product.productVariants || []).length === 0;

  const handleAdd = () => {
    if (!selected || unavailable) return;
    addToCart({
      productId: product.id,
      variantId: selected.id,
      name: product.name,
      variantName: selected.name,
      price: Number(selected.price ?? product.price),
      image: imageOf(product),
      quantity,
    });
    setAdded(true);
    setTimeout(() => setAdded(false), 2000);
  };

  return (
    <section className="mx-auto max-w-7xl px-4 py-8 sm:px-6 sm:py-12 lg:px-8 text-zinc-950 dark:text-zinc-50">
      {/* Breadcrumb Navigation */}
      <nav aria-label="Breadcrumb" className="mb-8 flex items-center gap-2 text-xs text-zinc-500 dark:text-zinc-400 tracking-wide">
        <Link to="/" className="hover:text-zinc-950 dark:hover:text-white transition-colors font-medium">
          Home
        </Link>
        <span>/</span>
        <Link to="/shop" className="hover:text-zinc-950 dark:hover:text-white transition-colors font-medium">
          Products
        </Link>
        {product.categoryName && (
          <>
            <span>/</span>
            <Link
              to={`/shop?category=${product.categoryId}`}
              className="hover:text-zinc-950 dark:hover:text-white transition-colors font-medium"
            >
              {product.categoryName}
            </Link>
          </>
        )}
        <span>/</span>
        <span className="truncate max-w-[200px] text-zinc-950 dark:text-white font-semibold">{product.name}</span>
      </nav>

      <div className="grid gap-12 lg:grid-cols-2 lg:gap-16 items-start">
        {/* Gallery Column */}
        <div className="space-y-4">
          <div className="relative aspect-square w-full overflow-hidden rounded-md border border-[#E2E4E9] bg-[#141519] dark:border-[#23252B]">
            <img
              className="h-full w-full object-cover transition-transform duration-500 hover:scale-[1.03]"
              src={images[index]?.imageUrl || fallbackImg}
              alt={images[index]?.altText || product.name}
              onError={(event) => {
                event.currentTarget.src = fallbackImg;
              }}
            />
          </div>

          {images.length > 1 && (
            <div className="flex gap-3 overflow-x-auto pb-2">
              {images.map((img, i) => (
                <button
                  key={img.id || i}
                  type="button"
                  onClick={() => setIndex(i)}
                  className={`h-20 w-16 shrink-0 overflow-hidden border transition-all duration-150 ${
                    i === index
                      ? "border-zinc-950 ring-1 ring-zinc-950 dark:border-white dark:ring-white"
                      : "border-zinc-200 opacity-60 hover:opacity-100 dark:border-zinc-800"
                  }`}
                >
                  <img
                    className="h-full w-full object-cover"
                    src={img.imageUrl}
                    alt=""
                    onError={(event) => {
                      event.currentTarget.src = ANTEIKU_FALLBACK_IMAGE;
                    }}
                  />
                </button>
              ))}
            </div>
          )}
        </div>

        {/* Product Information Column */}
        <div className="space-y-6">
          <div className="space-y-2 border-b border-zinc-200 dark:border-zinc-800 pb-6">
            <div className="flex items-center justify-between">
              <span className="text-[10px] font-bold uppercase tracking-[0.25em] text-zinc-500 dark:text-zinc-400">
                {product.brandName || "ANTEIKU ARCHIVE"}
              </span>
              {product.seriesName && (
                <span className="text-[10px] font-bold uppercase tracking-wider text-zinc-500 dark:text-zinc-400">
                  {product.seriesName}
                </span>
              )}
            </div>

            <h1 className="text-2xl font-bold tracking-tight text-zinc-950 dark:text-white sm:text-3xl lg:text-4xl">
              {product.name}
            </h1>

            <div className="flex items-baseline gap-4 pt-2">
              <span className="text-2xl font-extrabold tracking-tight text-[#F47521]">
                {money(selected?.price ?? product.price)}
              </span>
              <span className="rounded bg-[#2ABDBB]/15 px-2.5 py-0.5 text-[10px] font-extrabold uppercase tracking-wider text-[#2ABDBB]">
                {unavailable ? "Archived / Unavailable" : "In Stock · Official Studio Release"}
              </span>
            </div>
          </div>

          {/* Description */}
          <div className="text-xs leading-relaxed text-zinc-600 dark:text-zinc-400 space-y-3">
            <p className="whitespace-pre-line">
              {product.description ||
                "Acquired directly from verified Tokyo creators and licensed Japanese workshops. Hand-inspected prior to archival dispatch."}
            </p>
          </div>

          {/* Variant Selection */}
          {product.productVariants?.length > 0 && (
            <div className="space-y-3 pt-2">
              <span className="text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white">
                Select Option / Edition
              </span>
              <div className="flex flex-wrap gap-2">
                {product.productVariants.map((variant) => (
                  <button
                    key={variant.id}
                    type="button"
                    onClick={() => setSelected(variant)}
                    className={`rounded border px-4 py-2.5 text-xs font-bold uppercase tracking-wider transition-all ${
                      selected?.id === variant.id
                        ? "border-[#F47521] bg-[#F47521] text-black"
                        : "border-[#E2E4E9] bg-white text-[#141519] hover:border-[#F47521] dark:border-[#2E313A] dark:bg-[#141519] dark:text-white dark:hover:border-[#F47521]"
                    }`}
                  >
                    {variant.name || [variant.size, variant.color].filter(Boolean).join(" / ") || variant.sku}
                  </button>
                ))}
              </div>
            </div>
          )}

          {/* Stepper + Action Buttons */}
          <div className="space-y-3 pt-4">
            <div className="flex items-center gap-3">
              {/* Stepper */}
              <div className="flex h-12 items-center border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950">
                <button
                  type="button"
                  aria-label="Decrease quantity"
                  disabled={quantity === 1}
                  onClick={() => setQuantity((v) => Math.max(1, v - 1))}
                  className="px-3.5 h-full flex items-center justify-center text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white disabled:opacity-30 transition-colors"
                >
                  <Minus size={14} />
                </button>
                <span className="w-8 text-center text-xs font-bold tabular-nums text-zinc-950 dark:text-white">
                  {quantity}
                </span>
                <button
                  type="button"
                  aria-label="Increase quantity"
                  onClick={() => setQuantity((v) => v + 1)}
                  className="px-3.5 h-full flex items-center justify-center text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white transition-colors"
                >
                  <Plus size={14} />
                </button>
              </div>

              {/* Add to Bag Button */}
              <button
                type="button"
                onClick={handleAdd}
                disabled={unavailable || !selected}
                className={`flex-1 h-12 rounded flex items-center justify-center gap-2 text-xs font-extrabold uppercase tracking-widest transition-colors ${
                  added
                    ? "bg-[#2ABDBB] text-black"
                    : "bg-[#F47521] text-black hover:bg-[#FF8533] disabled:opacity-40"
                }`}
              >
                {added ? (
                  <>
                    <Check size={16} strokeWidth={2.5} />
                    <span>Added to Bag</span>
                  </>
                ) : (
                  <>
                    <ShoppingBag size={15} strokeWidth={2.2} />
                    <span>Add to Bag</span>
                  </>
                )}
              </button>

              {/* Wishlist Heart Button */}
              <button
                type="button"
                disabled={wishBusy}
                aria-pressed={wished}
                onClick={save}
                aria-label={wished ? "Remove from wishlist" : "Save to wishlist"}
                className={`h-12 w-12 rounded flex items-center justify-center border transition-colors ${
                  wished
                    ? "border-[#F47521] bg-[#F47521] text-black"
                    : "border-[#E2E4E9] bg-white text-[#141519] hover:border-[#F47521] hover:text-[#F47521] dark:border-[#2E313A] dark:bg-[#141519] dark:text-white dark:hover:border-[#F47521] dark:hover:text-[#F47521]"
                }`}
              >
                <Heart size={18} fill={wished ? "currentColor" : "none"} />
              </button>
            </div>

            {wishMessage && (
              <p role="status" className="text-xs font-semibold text-zinc-950 dark:text-white pt-1">
                {wishMessage}
              </p>
            )}
          </div>

          {/* Specifications Table */}
          <dl className="mt-8 grid grid-cols-2 gap-y-3 border-t border-zinc-200 dark:border-zinc-800 pt-6 text-xs">
            <dt className="text-zinc-500 dark:text-zinc-400 uppercase tracking-wider font-semibold">Category</dt>
            <dd className="text-zinc-950 dark:text-white font-semibold">{product.categoryName || "—"}</dd>

            <dt className="text-zinc-500 dark:text-zinc-400 uppercase tracking-wider font-semibold">Series</dt>
            <dd className="text-zinc-950 dark:text-white font-semibold">{product.seriesName || "—"}</dd>

            <dt className="text-zinc-500 dark:text-zinc-400 uppercase tracking-wider font-semibold">Studio / Brand</dt>
            <dd className="text-zinc-950 dark:text-white font-semibold">{product.brandName || "ANTEIKU"}</dd>

            <dt className="text-zinc-500 dark:text-zinc-400 uppercase tracking-wider font-semibold">Item SKU</dt>
            <dd className="text-zinc-950 dark:text-white font-mono font-semibold">{selected?.sku || product.sku || "—"}</dd>
          </dl>

          {/* Guarantee Badges */}
          <div className="border-t border-zinc-200 dark:border-zinc-800 pt-6 grid grid-cols-2 gap-4 text-xs text-zinc-500 dark:text-zinc-400">
            <div className="flex items-center gap-2">
              <ShieldCheck size={16} className="text-zinc-950 dark:text-white" />
              <span className="font-semibold text-zinc-950 dark:text-white">Official License Certificate</span>
            </div>
            <div className="flex items-center gap-2">
              <Truck size={16} className="text-zinc-950 dark:text-white" />
              <span className="font-semibold text-zinc-950 dark:text-white">Archival Double-Boxing</span>
            </div>
          </div>
        </div>
      </div>

      {/* Related Products Section */}
      {related.length > 0 && (
        <div className="mt-20 border-t border-zinc-200 dark:border-zinc-800 pt-12">
          <div className="flex items-end justify-between pb-6">
            <div>
              <p className="text-[10px] font-bold uppercase tracking-[0.25em] text-zinc-500 dark:text-zinc-400">
                Curated Suggestions
              </p>
              <h2 className="mt-1 text-2xl font-bold tracking-tight text-zinc-950 dark:text-white">
                Related Products
              </h2>
            </div>
            <Link to="/shop" className="text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white hover:underline underline-offset-4">
              View All →
            </Link>
          </div>

          <div className="grid grid-cols-2 gap-x-4 gap-y-9 sm:grid-cols-4">
            {related.map((p) => (
              <ProductCard
                key={p.id}
                product={p}
                onAdd={(prod, variant) => addToCart(toCartItem(prod, variant))}
              />
            ))}
          </div>
        </div>
      )}
    </section>
  );
}

/* =========================================================================
   4. PRODUCT REVIEWS PAGE
   ========================================================================= */
export function ProductReviewsPage() {
  const { id } = useParams();
  const { user } = useContext(StoreContext);
  const location = useLocation();
  const [reviews, setReviews] = useState([]);
  const [loadedFor, setLoadedFor] = useState("");
  const [error, setError] = useState("");
  const [comment, setComment] = useState("");
  const [rating, setRating] = useState("5");
  const [submitting, setSubmitting] = useState(false);
  const [feedback, setFeedback] = useState("");

  useEffect(() => {
    let active = true;
    if (!user) return () => { active = false; };
    const requestKey = `${id}:${user.id}`;
    accountApi
      .productReviews(id)
      .then((items) => {
        if (active) {
          setReviews(Array.isArray(items) ? items : []);
          setError("");
          setLoadedFor(requestKey);
        }
      })
      .catch((err) => {
        if (!active) return;
        if (err.response?.status === 404) setReviews([]);
        else setError(messageFrom(err));
        setLoadedFor(requestKey);
      });
    return () => { active = false; };
  }, [id, user]);

  const loading = Boolean(user) && loadedFor !== `${id}:${user.id}`;

  const submit = async (event) => {
    event.preventDefault();
    if (!user || submitting || !comment.trim()) return;
    setSubmitting(true);
    setFeedback("");
    setError("");
    try {
      const created = await accountApi.createReview({
        rating: Number(rating),
        comment: comment.trim(),
        userId: user.id,
        productId: Number(id),
      });
      if (!created || created.id == null) {
        throw new Error("The review endpoint did not confirm a saved review. Please try again.");
      }
      setReviews((current) => [created, ...current]);
      setComment("");
      setFeedback("Your collector review has been submitted.");
    } catch (err) {
      setError(messageFrom(err));
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <section className="mx-auto w-full min-w-0 max-w-7xl px-4 pb-16 sm:px-6 lg:px-8 text-zinc-950 dark:text-zinc-50">
      <div className="border-t border-zinc-200 dark:border-zinc-800 pt-12">
        <div className="flex flex-col sm:flex-row sm:items-baseline sm:justify-between gap-4">
          <div>
            <p className="text-[10px] font-bold uppercase tracking-[0.25em] text-zinc-500 dark:text-zinc-400">
              Customer Reviews
            </p>
            <h2 className="mt-1 text-2xl font-bold tracking-tight text-zinc-950 dark:text-white">
              Verified Collector Feedback
            </h2>
          </div>
          <span className="text-xs font-semibold text-zinc-500 dark:text-zinc-400">
            {reviews.length} {reviews.length === 1 ? "Review" : "Reviews"}
          </span>
        </div>

        {!user ? (
          <div className="mt-6 border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-6 text-center text-xs text-zinc-500 dark:text-zinc-400">
            <p>Sign in to read client reviews and share your impressions of this piece.</p>
            <Link
              to={`/login?returnTo=${encodeURIComponent(`${location.pathname}${location.search}`)}`}
              state={{ notice: "Sign in to view and write product reviews." }}
              className="mt-3 inline-block font-bold uppercase tracking-wider text-zinc-950 dark:text-white underline underline-offset-4"
            >
              Sign In to Your Account
            </Link>
          </div>
        ) : loading ? (
          <p className="mt-6 text-xs text-zinc-500 dark:text-zinc-400">Loading reviews…</p>
        ) : (
          <div className="mt-8 grid gap-10 lg:grid-cols-[1fr_360px]">
            {/* Reviews List */}
            <div className="space-y-4">
              {error && <Notice>{error}</Notice>}
              {feedback && <Notice type="info">{feedback}</Notice>}

              {reviews.length === 0 ? (
                <div className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-8 text-center text-xs text-zinc-500 dark:text-zinc-400">
                  No collector reviews have been registered for this piece yet.
                </div>
              ) : (
                <div className="divide-y divide-zinc-200 border border-zinc-200 bg-white dark:divide-zinc-800 dark:border-zinc-800 dark:bg-zinc-950">
                  {reviews.map((review) => (
                    <article key={review.id} className="p-5 space-y-2">
                      <div className="flex items-center justify-between">
                        <div className="flex items-center gap-2">
                          <span className="text-sm font-bold text-zinc-950 dark:text-white">
                            {review.userName || "Verified Collector"}
                          </span>
                          <span className="text-[9px] font-bold uppercase tracking-wider text-zinc-950 bg-zinc-100 px-1.5 py-0.5 border border-zinc-200 dark:text-zinc-100 dark:bg-zinc-900 dark:border-zinc-700">
                            Verified
                          </span>
                        </div>
                        <span className="text-[10px] text-zinc-500 dark:text-zinc-400">
                          {review.createdAt ? new Date(review.createdAt).toLocaleDateString() : "Date unavailable"}
                        </span>
                      </div>

                      {/* Stars */}
                      <div className="flex items-center gap-1 text-zinc-950 dark:text-white">
                        {Array.from({ length: 5 }).map((_, i) => (
                          <Star
                            key={i}
                            size={12}
                            fill={i < (review.rating || 5) ? "currentColor" : "none"}
                            className={
                              i < (review.rating || 5)
                                ? "text-zinc-950 dark:text-white"
                                : "text-zinc-300 dark:text-zinc-700"
                            }
                          />
                        ))}
                      </div>

                      <p className="text-xs leading-relaxed text-zinc-600 dark:text-zinc-400 whitespace-pre-line pt-1">
                        {review.comment}
                      </p>
                    </article>
                  ))}
                </div>
              )}
            </div>

            {/* Submit Review Form */}
            <div className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-6 h-fit space-y-4">
              <h3 className="text-sm font-bold uppercase tracking-wider text-zinc-950 dark:text-white">
                Write a Review
              </h3>

              <form onSubmit={submit} className="space-y-4 text-xs">
                <label className="block space-y-1.5">
                  <span className="font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
                    Rating
                  </span>
                  <select
                    value={rating}
                    onChange={(e) => setRating(e.target.value)}
                    className="field text-xs"
                  >
                    <option value="5">★★★★★ — 5 (Museum Quality)</option>
                    <option value="4">★★★★☆ — 4 (Excellent)</option>
                    <option value="3">★★★☆☆ — 3 (Satisfactory)</option>
                    <option value="2">★★☆☆☆ — 2 (Below Standard)</option>
                    <option value="1">★☆☆☆☆ — 1 (Poor)</option>
                  </select>
                </label>

                <label className="block space-y-1.5">
                  <span className="font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
                    Your Review
                  </span>
                  <textarea
                    required
                    maxLength={1000}
                    rows="4"
                    value={comment}
                    onChange={(e) => setComment(e.target.value)}
                    className="field text-xs resize-y"
                    placeholder="Describe detail, authenticity, packaging, and display quality..."
                  />
                  <span className="block text-[10px] text-zinc-500 dark:text-zinc-400">
                    Maximum 1,000 characters.
                  </span>
                </label>

                <Button disabled={submitting || !comment.trim()} className="w-full">
                  {submitting ? "Submitting…" : "Publish Review"}
                </Button>
              </form>
            </div>
          </div>
        )}
      </div>
    </section>
  );
}

/* =========================================================================
   5. CART PAGE
   ========================================================================= */
export function CartPage() {
  const { cart, updateQuantity, removeFromCart, user } = useContext(StoreContext);
  const navigate = useNavigate();

  const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);

  return (
    <Page
      eyebrow="Bag"
      title="Shopping Cart"
      subtitle="Review your selected anime figures and merchandise before proceeding to checkout."
    >
      {cart.length === 0 ? (
        <div className="flex flex-col items-center justify-center border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-16 text-center">
          <div className="flex h-16 w-16 items-center justify-center border border-zinc-950 bg-white text-zinc-950 dark:border-white dark:bg-zinc-950 dark:text-white">
            <ShoppingBag size={24} strokeWidth={1.75} />
          </div>
          <h2 className="mt-4 text-lg font-bold text-zinc-950 dark:text-white">
            Your shopping cart is empty
          </h2>
          <p className="mt-1.5 max-w-sm text-xs leading-relaxed text-zinc-500 dark:text-zinc-400">
            Discover official Japanese figurines, exclusive releases, and collection pieces.
          </p>
          <Link
            to="/shop"
            className="mt-6 inline-flex items-center gap-2 border border-zinc-950 bg-zinc-950 px-7 py-3.5 text-xs font-bold uppercase tracking-widest text-white hover:bg-zinc-800 dark:border-white dark:bg-white dark:text-zinc-950 dark:hover:bg-zinc-200 transition-colors"
          >
            <span>Explore The Collection</span>
            <ArrowRight size={14} />
          </Link>
        </div>
      ) : (
        <div className="grid gap-10 lg:grid-cols-[1fr_360px]">
          {/* Items List */}
          <div className="border border-zinc-200 bg-white divide-y divide-zinc-200 dark:border-zinc-800 dark:bg-zinc-950 dark:divide-zinc-800">
            {cart.map((item) => (
              <div key={item.variantId} className="flex gap-5 p-5 sm:p-6">
                <img
                  src={item.image || ANTEIKU_FALLBACK_IMAGE}
                  alt=""
                  className="h-28 w-24 shrink-0 border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 object-cover"
                  onError={(e) => {
                    e.currentTarget.src = ANTEIKU_FALLBACK_IMAGE;
                  }}
                />

                <div className="flex flex-1 flex-col justify-between">
                  <div>
                    <div className="flex items-start justify-between gap-2">
                      <Link
                        to={`/product/${item.productId}`}
                        className="text-sm font-bold text-zinc-950 dark:text-white hover:underline transition-colors"
                      >
                        {item.name}
                      </Link>
                      <button
                        type="button"
                        aria-label={`Remove ${item.name}`}
                        onClick={() => removeFromCart(item.variantId)}
                        className="text-zinc-400 hover:text-zinc-950 dark:text-zinc-500 dark:hover:text-white transition-colors p-1"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>

                    {item.variantName && (
                      <p className="text-xs text-zinc-500 dark:text-zinc-400 mt-1 font-medium">
                        {item.variantName}
                      </p>
                    )}
                    <p className="text-xs font-bold text-zinc-950 dark:text-white mt-1">
                      {money(item.price)} each
                    </p>
                  </div>

                  <div className="flex items-center justify-between pt-3">
                    {/* Stepper */}
                    <div className="flex items-center border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950">
                      <button
                        type="button"
                        aria-label="Decrease quantity"
                        onClick={() => updateQuantity(item.variantId, item.quantity - 1)}
                        className="px-2.5 py-1 text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white transition-colors"
                      >
                        <Minus size={13} />
                      </button>
                      <span className="w-8 text-center text-xs font-bold tabular-nums text-zinc-950 dark:text-white">
                        {item.quantity}
                      </span>
                      <button
                        type="button"
                        aria-label="Increase quantity"
                        onClick={() => updateQuantity(item.variantId, item.quantity + 1)}
                        className="px-2.5 py-1 text-zinc-500 hover:text-zinc-950 dark:text-zinc-400 dark:hover:text-white transition-colors"
                      >
                        <Plus size={13} />
                      </button>
                    </div>

                    <span className="text-sm font-bold text-zinc-950 dark:text-white">
                      {money(item.price * item.quantity)}
                    </span>
                  </div>
                </div>
              </div>
            ))}
          </div>

          {/* Summary Sidebar */}
          <aside className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-6 h-fit space-y-5">
            <h2 className="text-sm font-bold uppercase tracking-wider text-zinc-950 dark:text-white border-b border-zinc-200 dark:border-zinc-800 pb-3">
              Order Summary
            </h2>

            <div className="space-y-3 text-xs">
              <div className="flex justify-between text-zinc-500 dark:text-zinc-400">
                <span>Items Subtotal</span>
                <span className="font-bold text-zinc-950 dark:text-white">{money(total)}</span>
              </div>
              <div className="flex justify-between text-zinc-500 dark:text-zinc-400">
                <span>Shipping & Insurance</span>
                <span>Calculated at checkout</span>
              </div>
              <div className="flex justify-between text-sm font-bold text-zinc-950 dark:text-white border-t border-zinc-200 dark:border-zinc-800 pt-3">
                <span>Subtotal</span>
                <span className="font-extrabold">{money(total)}</span>
              </div>
            </div>

            <Button
              onClick={() =>
                navigate(user ? "/checkout" : "/login?returnTo=/checkout", {
                  state: { notice: "Sign in or create an account to continue to checkout." },
                })
              }
              className="w-full"
            >
              <span>Proceed to Checkout</span>
              <ArrowRight size={14} />
            </Button>

            {!user && (
              <p className="text-[11px] leading-relaxed text-zinc-500 dark:text-zinc-400 text-center">
                You can browse as a guest. An account is required to complete dispatch and track your order.
              </p>
            )}
          </aside>
        </div>
      )}
    </Page>
  );
}

/* =========================================================================
   6. AUTHENTICATION PAGES (Login & Register)
   ========================================================================= */
function AuthPage({ register = false }) {
  const { user, signIn, syncCart } = useContext(StoreContext);
  const navigate = useNavigate();
  const location = useLocation();
  const [params] = useSearchParams();
  const returnTo = params.get("returnTo") || "/account";

  const [form, setForm] = useState(
    register
      ? {
          username: "",
          email: "",
          password: "",
          confirmPassword: "",
          firstName: "",
          lastName: "",
          phoneNumber: "",
          status: "ACTIVE",
        }
      : { email: "", password: "" }
  );

  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);

  if (user) return <Navigate to={returnTo} replace />;

  const submit = async (event) => {
    event.preventDefault();
    setBusy(true);
    setError("");
    try {
      if (register) await authApi.register(form);
      await signIn({ email: form.email, password: form.password });
      await syncCart().catch(() => {});
      navigate(returnTo, { replace: true });
    } catch (e) {
      setError(messageFrom(e));
    } finally {
      setBusy(false);
    }
  };

  return (
    <section className="mx-auto max-w-md px-4 py-16 sm:py-24 text-zinc-950 dark:text-zinc-50">
      <div className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-8 sm:p-10">
        <div className="text-center space-y-1">
          <p className="text-[10px] font-bold uppercase tracking-[0.25em] text-zinc-500 dark:text-zinc-400">
            Anteiku Member Access
          </p>
          <h1 className="text-2xl sm:text-3xl font-bold tracking-tight text-zinc-950 dark:text-white">
            {register ? "Create Account" : "Sign In"}
          </h1>
        </div>

        {location.state?.notice && <Notice type="info">{location.state.notice}</Notice>}

        <form onSubmit={submit} className="mt-8 space-y-4 text-xs">
          {register && (
            <div className="grid gap-4 sm:grid-cols-2">
              <Input
                label="First name"
                value={form.firstName}
                onChange={(v) => setForm({ ...form, firstName: v })}
              />
              <Input
                label="Last name"
                value={form.lastName}
                onChange={(v) => setForm({ ...form, lastName: v })}
              />
              <Input
                label="Username"
                value={form.username}
                onChange={(v) => setForm({ ...form, username: v })}
              />
              <Input
                label="Phone number"
                value={form.phoneNumber}
                onChange={(v) => setForm({ ...form, phoneNumber: v })}
              />
            </div>
          )}

          <Input
            label="Email Address"
            type="email"
            value={form.email}
            onChange={(v) => setForm({ ...form, email: v })}
          />
          <Input
            label="Password"
            type="password"
            value={form.password}
            onChange={(v) => setForm({ ...form, password: v })}
          />

          {register && (
            <Input
              label="Confirm Password"
              type="password"
              value={form.confirmPassword}
              onChange={(v) => setForm({ ...form, confirmPassword: v })}
            />
          )}

          {error && <Notice>{error}</Notice>}

          <Button disabled={busy} className="mt-4 w-full">
            {busy ? "Authenticating…" : register ? "Create Account" : "Sign In"}
          </Button>
        </form>

        <p className="mt-6 text-center text-xs text-zinc-500 dark:text-zinc-400">
          {register ? "Already registered with Anteiku?" : "New to the Archive?"}{" "}
          <Link
            to={`${register ? "/login" : "/register"}?returnTo=${encodeURIComponent(returnTo)}`}
            className="text-zinc-950 dark:text-white underline underline-offset-4 font-bold"
          >
            {register ? "Sign In" : "Create Account"}
          </Link>
        </p>
      </div>
    </section>
  );
}

const Input = ({ label, type = "text", value, onChange }) => (
  <label className="block space-y-1.5">
    <span className="font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100 text-[11px]">
      {label}
    </span>
    <input
      type={type}
      required
      value={value || ""}
      onChange={(e) => onChange(e.target.value)}
      className="field text-xs"
    />
  </label>
);

export const LoginPage = () => <AuthPage />;
export const RegisterPage = () => <AuthPage register />;

/* =========================================================================
   7. CHECKOUT PAGE
   ========================================================================= */
const countries = [
  "Cambodia",
  "Australia",
  "Canada",
  "China",
  "France",
  "Germany",
  "Japan",
  "Singapore",
  "South Korea",
  "Thailand",
  "United Kingdom",
  "United States",
  "Vietnam",
];

const checkoutPaymentOptions = [
  { value: "CASH_ON_DELIVERY", label: "Cash on Delivery", available: true },
  { value: "CREDIT_CARD", label: "Credit / Debit Card", available: false },
  { value: "PAYPAL", label: "PayPal", available: false },
  { value: "ABA", label: "ABA PayWay", available: false },
  { value: "ACLEDA", label: "ACLEDA", available: false },
  { value: "KHQR", label: "KHQR / Bakong", available: true },
];

const emptyShippingAddress = () => ({
  street: "",
  city: "",
  state: "",
  postalCode: "",
  country: "",
});

const shippingFromAddress = (address) => ({
  street: address.street || "",
  city: address.city || "",
  state: address.state || "",
  postalCode: address.postalCode || "",
  country: address.country || "",
});

const formatShippingAddress = (shipping) =>
  [
    shipping.street.trim(),
    `${shipping.city.trim()}, ${shipping.state.trim()} ${shipping.postalCode.trim()}`,
    shipping.country.trim(),
  ].join("\n");

export function CheckoutPage() {
  const { user, cart, syncCart, syncing, removeFromCart } = useContext(StoreContext);
  const [shipping, setShipping] = useState(emptyShippingAddress);
  const [addresses, setAddresses] = useState([]);
  const [addressesLoading, setAddressesLoading] = useState(true);
  const [addressError, setAddressError] = useState("");
  const [selectedAddressId, setSelectedAddressId] = useState("");
  const [fieldErrors, setFieldErrors] = useState({});
  const [paymentMethod, setPaymentMethod] = useState("CASH_ON_DELIVERY");
  const [couponCode, setCouponCode] = useState("");
  const [appliedCoupon, setAppliedCoupon] = useState(null);
  const [couponFeedback, setCouponFeedback] = useState(null);
  const [couponBusy, setCouponBusy] = useState(false);
  const [error, setError] = useState("");
  const [done, setDone] = useState(null);
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    let active = true;
    if (!user) return () => { active = false; };
    accountApi
      .addresses()
      .then((result) => {
        if (!active) return;
        const savedAddresses = Array.isArray(result) ? result : [];
        setAddresses(savedAddresses);
        const defaultAddress =
          savedAddresses.find((item) => item.isDefault) || savedAddresses[0];
        if (defaultAddress) {
          setSelectedAddressId(String(defaultAddress.id));
          setShipping(shippingFromAddress(defaultAddress));
        }
      })
      .catch((err) => {
        if (active) setAddressError(messageFrom(err));
      })
      .finally(() => {
        if (active) setAddressesLoading(false);
      });
    return () => { active = false; };
  }, [user]);

  const selectAddress = (address) => {
    setSelectedAddressId(String(address.id));
    setShipping(shippingFromAddress(address));
    setFieldErrors({});
  };

  const updateShipping = (key, value) => {
    setShipping((current) => ({ ...current, [key]: value }));
    setSelectedAddressId("");
    if (fieldErrors[key]) setFieldErrors((current) => ({ ...current, [key]: "" }));
  };

  const validate = () => {
    const nextErrors = {};
    if (!shipping.street.trim()) nextErrors.street = "Street address is required.";
    if (!shipping.city.trim()) nextErrors.city = "City is required.";
    if (!shipping.state.trim()) nextErrors.state = "State / Province is required.";
    if (!shipping.postalCode.trim()) nextErrors.postalCode = "Postal code is required.";
    if (!shipping.country.trim()) nextErrors.country = "Country selection is required.";
    setFieldErrors(nextErrors);
    return Object.keys(nextErrors).length === 0;
  };

  const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);

  const applyCoupon = async () => {
    const code = couponCode.trim();
    if (!code || couponBusy || busy) return;
    setCouponBusy(true);
    setCouponFeedback(null);
    try {
      const coupon = await accountApi.couponByCode(code);
      if (!coupon || !coupon.id) throw new Error("Coupon response did not confirm a valid coupon.");
      if (coupon.active === false) throw new Error(`Coupon ${coupon.code || code} is inactive.`);
      if (coupon.expirationDate && new Date(coupon.expirationDate).getTime() < Date.now()) {
        throw new Error(`Coupon ${coupon.code || code} expired.`);
      }
      if (coupon.minimumOrderAmount != null && total < Number(coupon.minimumOrderAmount)) {
        throw new Error(
          `Coupon requires a minimum order of ${money(coupon.minimumOrderAmount)}. Current total is ${money(total)}.`
        );
      }
      setAppliedCoupon(coupon);
      setCouponFeedback({ type: "info", message: `Coupon applied: ${coupon.code || code}.` });
    } catch (err) {
      setCouponFeedback({ type: "error", message: messageFrom(err) });
    } finally {
      setCouponBusy(false);
    }
  };

  const removeCoupon = () => {
    setAppliedCoupon(null);
    setCouponCode("");
    setCouponFeedback(null);
  };

  const submit = async (event) => {
  event.preventDefault();

  if (!validate() || busy || syncing || couponBusy) return;

  setBusy(true);
  setError("");

  try {
    const orderItems = cart.map((item) => ({
      productVariantId: item.variantId,
      quantity: item.quantity,
    }));

    const payload = {
  shippingAddress: formatShippingAddress(shipping),
  orderItems: cart.map((item) => ({
    productVariantId: Number(item.variantId),
    quantity: Number(item.quantity),
  })),
};

const created = await accountApi.createOrder(payload);

    if (paymentMethod === "KHQR") {
      const payment = await accountApi.createPayment({
        paymentMethod: "KHQR",
        amount: created.totalAmount,
        orderId: created.id,
      });

      setDone({
        ...created,
        payment,
      });
    } else {
      setDone(created);
    }

    cart.forEach((item) => removeFromCart(item.variantId));
  } catch (err) {
    setError(messageFrom(err));
  } finally {
    setBusy(false);
  }
};

  const field = (name, label, props = {}) => (
    <label className="block space-y-1.5 text-xs font-bold" htmlFor={`shipping-${name}`}>
      <span className="uppercase tracking-wider text-zinc-950 dark:text-zinc-100 text-[11px]">{label}</span>
      <input
        id={`shipping-${name}`}
        name={name}
        value={shipping[name]}
        onChange={(event) => updateShipping(name, event.target.value)}
        aria-invalid={Boolean(fieldErrors[name])}
        className={`field text-xs ${fieldErrors[name] ? "field-error" : ""}`}
        {...props}
      />
      {fieldErrors[name] && (
        <span className="block text-[11px] text-zinc-950 dark:text-zinc-100 font-semibold underline underline-offset-2">
          {fieldErrors[name]}
        </span>
      )}
    </label>
  );

  if (done) {
    return (
      <Page eyebrow="Confirmation" title="Order Confirmed">
        <div className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-6 sm:p-10 max-w-3xl space-y-6">
          <div className="flex items-start gap-4 border-b border-zinc-200 dark:border-zinc-800 pb-6">
            <span className="flex h-12 w-12 shrink-0 items-center justify-center border border-zinc-950 bg-zinc-950 text-white dark:border-white dark:bg-white dark:text-zinc-950">
              <Check size={24} />
            </span>
            <div className="min-w-0">
              <h2 className="text-xl font-bold text-zinc-950 dark:text-white">
                Order Placed Successfully
              </h2>
              <p className="mt-1 text-xs text-zinc-500 dark:text-zinc-400 font-mono">
                {done.orderNumber != null ? `Order Reference: #${done.orderNumber}` : `Record ID: ${done.id}`}
              </p>
            </div>
          </div>

          <div>
            <h3 className="text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white">
              Purchased Items
            </h3>
            <OrderItems items={done.orderItems} />
          </div>

          <dl className="space-y-2 border-t border-zinc-200 dark:border-zinc-800 py-4 text-xs">
            {[
              ["Subtotal", done.subTotal],
              ["Shipping Fee", done.shippingFee],
              ["Discount Applied", done.discountAmount],
            ].map(
              ([lbl, amt]) =>
                amt != null && (
                  <div key={lbl} className="flex justify-between text-zinc-500 dark:text-zinc-400">
                    <span>{lbl}</span>
                    <span className="text-zinc-950 dark:text-white font-semibold">{money(amt)}</span>
                  </div>
                )
            )}
          </dl>

          <div className="flex items-center justify-between border-t border-zinc-200 dark:border-zinc-800 pt-4 text-sm font-bold text-zinc-950 dark:text-white">
            <span>Order Total</span>
            <span className="font-extrabold">{money(done.totalAmount)}</span>
          </div>

          {done.payment?.qrCode && (
            <div className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-6 space-y-4">
              <div className="text-center">
                <h3 className="text-sm font-bold uppercase tracking-widest text-zinc-950 dark:text-white">
                  Complete Your Payment
                </h3>
                <p className="mt-2 text-xs text-zinc-500 dark:text-zinc-400">
                  Scan this KHQR code using Bakong or a supported banking app.
                </p>
              </div>

              <div className="flex justify-center border border-zinc-200 bg-white p-5">
                <QRCodeSVG
                  value={done.payment.qrCode}
                  size={240}
                  level="M"
                  includeMargin
                />
              </div>

              <div className="text-center space-y-2">
                <p className="text-xs text-zinc-500 dark:text-zinc-400">Amount to Pay</p>
                <p className="text-2xl font-extrabold text-zinc-950 dark:text-white">
                  {new Intl.NumberFormat("en-US", {
                    maximumFractionDigits: 0,
                  }).format(Number(done.payment.amount ?? 0))} ៛
                </p>

                <p className="text-xs font-semibold text-zinc-950 dark:text-white">
                  Payment Status: {done.payment.status ?? "PENDING"}
                </p>

                {done.payment.expiresAt && (
                  <p className="text-xs text-zinc-500 dark:text-zinc-400">
                    QR expires: {new Date(done.payment.expiresAt).toLocaleString()}
                  </p>
                )}
              </div>
            </div>
          )}
        </div>
      </Page>
    );
  }

  if (!cart.length) return <Navigate to="/cart" replace />;

  return (
    <Page
      eyebrow="Checkout"
      title="Complete Order"
      subtitle="Enter your shipping address and complete your order."
    >
      {error && <Notice>{error}</Notice>}

      <form onSubmit={submit} noValidate className="grid gap-10 lg:grid-cols-[1fr_360px]">
        <div className="space-y-8">
          {/* Shipping Address */}
          <fieldset className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-6 space-y-5">
            <legend className="text-sm font-bold uppercase tracking-wider text-zinc-950 dark:text-white px-2">
              Shipping Address
            </legend>

            {addressesLoading ? (
              <p className="text-xs text-zinc-500 dark:text-zinc-400">Loading saved addresses…</p>
            ) : addresses.length ? (
              <div className="space-y-2 border-b border-zinc-200 dark:border-zinc-800 pb-4">
                <span className="block text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white">
                  Select Saved Address
                </span>
                <div className="grid gap-2">
                  {addresses.map((address) => (
                    <label
                      key={address.id}
                      className={`block cursor-pointer border p-3 text-xs transition-colors ${
                        String(address.id) === selectedAddressId
                          ? "border-zinc-950 bg-zinc-50 text-zinc-950 font-semibold dark:border-white dark:bg-zinc-900 dark:text-white"
                          : "border-zinc-200 hover:border-zinc-950 text-zinc-500 dark:border-zinc-800 dark:hover:border-zinc-200 dark:text-zinc-400"
                      }`}
                    >
                      <span className="flex items-start gap-3">
                        <input
                          type="radio"
                          name="saved-address"
                          checked={String(address.id) === selectedAddressId}
                          onChange={() => selectAddress(address)}
                          className="mt-0.5 accent-zinc-950 dark:accent-white"
                        />
                        <span>
                          {address.street} · {address.city}, {address.state} {address.postalCode} · {address.country}
                          {address.isDefault && (
                            <span className="ml-2 inline-block text-[10px] font-bold text-zinc-950 dark:text-white uppercase">
                              [Default]
                            </span>
                          )}
                        </span>
                      </span>
                    </label>
                  ))}
                </div>
              </div>
            ) : null}

            {addressError && (
              <p className="text-xs font-semibold text-zinc-950 dark:text-zinc-200">
                Saved addresses could not be loaded. Enter shipping destination below.
              </p>
            )}

            {field("street", "Street Address", {
              autoComplete: "street-address",
              placeholder: "Street number, avenue, suite, or building name",
            })}

            <div className="grid gap-4 sm:grid-cols-2">
              {field("city", "City", { autoComplete: "address-level2" })}
              {field("state", "State / Province", { autoComplete: "address-level1" })}
            </div>

            <div className="grid gap-4 sm:grid-cols-2">
              {field("postalCode", "Postal Code", { autoComplete: "postal-code" })}
              <label className="block space-y-1.5 text-xs font-bold">
                <span className="uppercase tracking-wider text-zinc-950 dark:text-zinc-100 text-[11px]">Country</span>
                <select
                  id="shipping-country"
                  name="country"
                  value={shipping.country}
                  onChange={(event) => updateShipping("country", event.target.value)}
                  className={`field text-xs ${fieldErrors.country ? "field-error" : ""}`}
                >
                  <option value="">Select country</option>
                  {countries.map((c) => (
                    <option key={c} value={c}>
                      {c}
                    </option>
                  ))}
                </select>
                {fieldErrors.country && (
                  <span className="block text-[11px] text-zinc-950 dark:text-zinc-100 font-semibold underline underline-offset-2">
                    {fieldErrors.country}
                  </span>
                )}
              </label>
            </div>
          </fieldset>

          {/* Payment Method */}
          <fieldset className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-6 space-y-4">
            <legend className="text-sm font-bold uppercase tracking-wider text-zinc-950 dark:text-white px-2">
              Payment Method
            </legend>

            <div className="space-y-2">
              {checkoutPaymentOptions.map((opt) => (
                <label
                  key={opt.value}
                  className={`flex items-start gap-3 border p-4 text-xs transition-colors ${
                    opt.available
                      ? "cursor-pointer border-zinc-200 bg-white text-zinc-950 hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:hover:border-zinc-200"
                      : "cursor-not-allowed border-zinc-200 opacity-40 text-zinc-500 dark:border-zinc-800 dark:text-zinc-500"
                  }`}
                >
                  <input
                    type="radio"
                    name="payment-method"
                    value={opt.value}
                    checked={paymentMethod === opt.value}
                    disabled={!opt.available || busy || syncing}
                    onChange={() => opt.available && setPaymentMethod(opt.value)}
                    className="mt-0.5 accent-zinc-950 dark:accent-white"
                  />
                  <div className="flex-1 flex justify-between">
                    <span className="font-bold text-zinc-950 dark:text-white">{opt.label}</span>
                    <span className="text-[10px] uppercase font-bold tracking-wider text-zinc-500 dark:text-zinc-400">
                      {opt.available ? "Available" : "Unavailable"}
                    </span>
                  </div>
                </label>
              ))}
            </div>

            <p className="text-xs text-zinc-500 dark:text-zinc-400 leading-relaxed">
              Anteiku adheres to secure collector order processing. Cash on Delivery is currently selected for your region.
            </p>
          </fieldset>
        </div>

        {/* Order Summary Sidebar */}
        <aside className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-6 h-fit space-y-5">
          <h2 className="text-sm font-bold uppercase tracking-wider text-zinc-950 dark:text-white border-b border-zinc-200 dark:border-zinc-800 pb-3">
            Order Summary
          </h2>

          <div className="space-y-3 divide-y divide-zinc-200 dark:divide-zinc-800 text-xs">
            {cart.map((item) => (
              <div key={item.variantId} className="flex justify-between pt-2">
                <span className="text-zinc-950 dark:text-zinc-100 font-medium">
                  {item.name} × {item.quantity}
                </span>
                <span className="font-bold text-zinc-950 dark:text-white">
                  {money(item.price * item.quantity)}
                </span>
              </div>
            ))}
          </div>

          {/* Coupon Code Section */}
          <div className="border-t border-zinc-200 dark:border-zinc-800 pt-4 space-y-2">
            <label htmlFor="coupon-code-checkout" className="block text-[11px] font-bold uppercase tracking-wider text-zinc-950 dark:text-zinc-100">
              Discount Code / Coupon
            </label>
            <div className="flex gap-2">
              <input
                id="coupon-code-checkout"
                value={couponCode}
                disabled={Boolean(appliedCoupon) || couponBusy || busy}
                onChange={(e) => {
                  setCouponCode(e.target.value);
                  setCouponFeedback(null);
                }}
                placeholder="Enter coupon code"
                className="field text-xs flex-1"
              />
              {appliedCoupon ? (
                <button
                  type="button"
                  onClick={removeCoupon}
                  className="border border-zinc-950 px-3 text-xs font-bold text-zinc-950 hover:bg-zinc-950 hover:text-white dark:border-white dark:text-white dark:hover:bg-white dark:hover:text-zinc-950 transition-colors"
                >
                  Remove
                </button>
              ) : (
                <button
                  type="button"
                  onClick={applyCoupon}
                  disabled={!couponCode.trim() || couponBusy || busy}
                  className="border border-zinc-950 bg-zinc-950 px-4 text-xs font-bold uppercase text-white hover:bg-zinc-800 dark:border-white dark:bg-white dark:text-zinc-950 dark:hover:bg-zinc-200 disabled:opacity-40 transition-colors"
                >
                  {couponBusy ? "Checking…" : "Apply"}
                </button>
              )}
            </div>

            {couponFeedback && (
              <p
                className={`text-xs font-semibold ${
                  couponFeedback.type === "error"
                    ? "text-zinc-950 dark:text-white underline underline-offset-2"
                    : "text-zinc-700 dark:text-zinc-300"
                }`}
              >
                {couponFeedback.message}
              </p>
            )}
          </div>

          <div className="border-t border-zinc-200 dark:border-zinc-800 pt-3 space-y-2 text-xs">
            <div className="flex justify-between text-zinc-500 dark:text-zinc-400">
              <span>Items Total</span>
              <span className="font-bold text-zinc-950 dark:text-white">{money(total)}</span>
            </div>
            {appliedCoupon && (
              <div className="flex justify-between text-zinc-950 dark:text-white font-semibold">
                <span>Coupon ({appliedCoupon.code})</span>
                <span>Applied</span>
              </div>
            )}
            <div className="flex justify-between text-sm font-bold text-zinc-950 dark:text-white pt-2 border-t border-zinc-200 dark:border-zinc-800">
              <span>Total Due</span>
              <span className="font-extrabold">{money(total)}</span>
            </div>
          </div>

          <Button disabled={busy || syncing || couponBusy} className="w-full">
            {busy || syncing ? "Processing Order…" : "Place Order"}
          </Button>
        </aside>
      </form>
    </Page>
  );
}

/* =========================================================================
   8. SERIES & DISCOVER PAGES
   ========================================================================= */
export function SeriesPage() {
  const [series, setSeries] = useState(null);
  const [artwork, setArtwork] = useState({});
  const [query, setQuery] = useState("");
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    Promise.allSettled([catalogueApi.series(), catalogueApi.allProducts()])
      .then(([seriesRes, productsRes]) => {
        const products = productsRes.status === "fulfilled" ? productsRes.value || [] : [];
        const dbSeries = seriesRes.status === "fulfilled" ? seriesRes.value || [] : [];

        if (seriesRes.status === "rejected" && productsRes.status === "rejected") {
          throw seriesRes.reason || productsRes.reason;
        }

        const counts = new Map();
        products.forEach((product) => {
          if (product.seriesId != null) {
            const key = String(product.seriesId);
            counts.set(key, (counts.get(key) || 0) + 1);
          }
        });

        const merged = new Map();
        dbSeries.forEach((s) => {
          if (s?.id != null && s?.name) {
            const key = String(s.id);
            merged.set(key, {
              id: s.id,
              name: s.name,
              description: s.description || "",
              count: counts.get(key) || 0,
            });
          }
        });
        products.forEach((product) => {
          if (product.seriesId != null && product.seriesName) {
            const key = String(product.seriesId);
            if (!merged.has(key)) {
              merged.set(key, {
                id: product.seriesId,
                name: product.seriesName,
                description: "",
                count: counts.get(key) || 0,
              });
            }
          }
        });

        const sorted = [...merged.values()].sort((a, b) => {
          if (b.count !== a.count) return b.count - a.count;
          return a.name.localeCompare(b.name);
        });

        if (active) {
          setSeries(sorted);
          fetchAnimeSeriesArtwork(sorted.map((s) => s.name)).then((artMap) => {
            if (active) setArtwork(artMap);
          });
        }
      })
      .catch((err) => {
        if (active) setError(messageFrom(err));
      })
      .finally(() => {
        if (active) setSeries((current) => current || []);
      });
    return () => { active = false; };
  }, []);

  if (error) {
    return (
      <Page eyebrow="The Drop" title="Anime Series Archive">
        <Notice>{error}</Notice>
      </Page>
    );
  }
  if (!series) return <Loading />;

  const filteredSeries = query.trim()
    ? series.filter((s) => s.name.toLowerCase().includes(query.trim().toLowerCase()))
    : series;

  return (
    <Page
      eyebrow="The Drop"
      title="Anime Series"
      subtitle="Select any anime series to view its dedicated collection page and official collector drops."
      actions={
        <div className="relative w-full sm:w-64">
          <Search size={14} className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-[#8E8774]" />
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Find series (e.g. Naruto, Bleach)..."
            className="h-9 w-full rounded-full border border-[#E5E2DA] bg-white pl-8 pr-3 text-xs text-black placeholder:text-[#8E8774] outline-none focus:border-[#FF640A] dark:border-[#2E313D] dark:bg-[#171920] dark:text-white"
          />
        </div>
      }
    >
      {filteredSeries.length ? (
        <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {filteredSeries.map((item) => {
            const fallback = seriesFallbackImage(item.name, item.id);
            const img = artwork[item.name] || fallback;
            return (
              <Link
                key={item.id}
                to={`/series/${item.id}`}
                state={{ seriesName: item.name, seriesDescription: item.description }}
                className="group overflow-hidden rounded-md border border-[#E2E4E9] bg-white transition-all hover:border-[#F47521] hover:shadow-lg hover:shadow-[#F47521]/10 dark:border-[#23252B] dark:bg-[#141519] dark:hover:border-[#F47521] flex flex-col"
              >
                <div className="relative aspect-[16/9] w-full overflow-hidden bg-[#141519]">
                  <img
                    src={img}
                    alt={item.name}
                    loading="lazy"
                    onError={(e) => {
                      e.currentTarget.src = fallback;
                    }}
                    className="h-full w-full object-cover object-center transition-transform duration-500 group-hover:scale-105"
                  />
                  <div className="absolute inset-0 bg-gradient-to-t from-black/85 via-black/25 to-transparent" />
                  <span className="absolute top-3 left-3 rounded bg-black/75 backdrop-blur-sm border border-white/15 px-2 py-0.5 text-[9px] font-extrabold uppercase tracking-[0.16em] text-[#2ABDBB]">
                    Series #{item.id}
                  </span>
                  <span className="absolute bottom-3 right-3 rounded bg-[#F47521] px-2 py-0.5 text-[10px] font-extrabold uppercase tracking-wider text-black">
                    {item.count > 0 ? `${item.count} ${item.count === 1 ? "Item" : "Items"}` : "Explore"}
                  </span>
                </div>

                <div className="p-5 flex-1 flex flex-col justify-between">
                  <div>
                    <h2 className="text-lg font-extrabold text-[#141519] dark:text-white group-hover:text-[#F47521] transition-colors">
                      {item.name}
                    </h2>
                    {item.description && (
                      <p className="mt-1 text-xs text-[#59595B] dark:text-[#A0A0A8] line-clamp-2">
                        {item.description}
                      </p>
                    )}
                  </div>
                  <span className="mt-4 inline-flex items-center gap-1.5 text-xs font-extrabold uppercase tracking-wider text-[#F47521] group-hover:translate-x-1 transition-transform">
                    <span>Open {item.name} Series</span>
                    <span>→</span>
                  </span>
                </div>
              </Link>
            );
          })}
        </div>
      ) : (
        <p className="rounded border border-[#E2E4E9] bg-[#F7F7F9] dark:border-[#23252B] dark:bg-[#141519] p-12 text-center text-xs text-[#8A8A93]">
          No matching anime series found.
        </p>
      )}
    </Page>
  );
}

export function SeriesDetailPage() {
  const { id } = useParams();
  const location = useLocation();
  const { addToCart } = useContext(StoreContext);
  const [bannerImg, setBannerImg] = useState("");
  const [state, setState] = useState({
    loading: true,
    products: [],
    name: location.state?.seriesName || "",
    description: location.state?.seriesDescription || "",
    error: "",
  });

  useEffect(() => {
    let active = true;
    setState((prev) => ({
      ...prev,
      loading: true,
      name: location.state?.seriesName || "",
      description: location.state?.seriesDescription || "",
      error: "",
    }));

    Promise.allSettled([
      catalogueApi.seriesById(id),
      catalogueApi.productsForSeries(id),
    ])
      .then(async ([seriesRes, productsRes]) => {
        const seriesInfo = seriesRes.status === "fulfilled" ? seriesRes.value : null;
        let products = productsRes.status === "fulfilled" ? productsRes.value || [] : [];

        // If /api/product/series/:id returned 404 (e.g. empty series), treat gracefully as empty array
        if (productsRes.status === "rejected" && productsRes.reason?.response?.status !== 404) {
          const all = await catalogueApi.allProducts().catch(() => []);
          products = all.filter((p) => String(p.seriesId) === String(id));
        }

        let name =
          seriesInfo?.name ||
          products.find((product) => product.seriesName)?.seriesName ||
          location.state?.seriesName ||
          "";
        const description =
          seriesInfo?.description ||
          location.state?.seriesDescription ||
          "";

        if (!name) {
          const allSeries = await catalogueApi.series().catch(() => []);
          name = allSeries.find((s) => String(s.id) === String(id))?.name || `Series #${id}`;
        }

        if (active) {
          setState({ loading: false, products, name, description, error: "" });
          if (name) {
            fetchAnimeSeriesArtwork([name]).then((artMap) => {
              if (active && artMap[name]) setBannerImg(artMap[name]);
            });
          }
        }
      })
      .catch((err) => {
        if (active)
          setState({
            loading: false,
            products: [],
            name: location.state?.seriesName || "",
            description: location.state?.seriesDescription || "",
            error: messageFrom(err),
          });
      });
    return () => { active = false; };
  }, [id, location.state?.seriesName, location.state?.seriesDescription]);

  if (state.loading) return <Loading />;
  if (state.error) {
    return (
      <Page eyebrow="Series" title={state.name || "Series Details"}>
        <Notice>{state.error}</Notice>
        <Link to="/series" className="mt-4 inline-block text-xs font-bold uppercase tracking-wider text-[#FF640A] hover:underline">
          ← Back to The Drop
        </Link>
      </Page>
    );
  }

  return (
    <Page
      eyebrow="Series Showcase"
      title={state.name || "Series Details"}
      subtitle={state.description || `Displaying all verified collectibles registered under ${state.name}.`}
      actions={
        <div className="flex flex-wrap items-center gap-3">
          {state.products.length > 0 && (
            <Link
              to={`/shop?series=${id}`}
              className="inline-flex items-center gap-1.5 rounded-full bg-[#FF640A] px-4 py-2 text-xs font-bold text-black hover:bg-[#E05200] transition-colors"
            >
              <span>Filter in Shop</span>
              <ArrowRight size={13} />
            </Link>
          )}
          <Link
            to="/series"
            className="inline-flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white hover:text-[#FF640A] transition-colors"
          >
            <span>← All Series</span>
          </Link>
        </div>
      }
    >
      {bannerImg && (
        <div className="relative mb-8 h-44 sm:h-56 w-full overflow-hidden rounded-[12px] bg-[#141519]">
          <img
            src={bannerImg}
            alt={state.name}
            className="h-full w-full object-cover object-center opacity-80"
          />
          <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/30 to-transparent" />
          <div className="absolute bottom-4 left-5 right-5 flex items-end justify-between gap-4">
            <div>
              <span className="inline-block rounded bg-[#FF640A] px-2.5 py-0.5 text-[10px] font-extrabold uppercase tracking-wider text-black">
                Official Series Collection
              </span>
              <h2 className="mt-1.5 font-display text-2xl sm:text-3xl font-bold text-white">
                {state.name}
              </h2>
            </div>
            <span className="rounded bg-black/70 px-3 py-1 font-mono text-xs font-bold text-white">
              {state.products.length} {state.products.length === 1 ? "Item" : "Items"}
            </span>
          </div>
        </div>
      )}

      {state.products.length ? (
        <div className="grid grid-cols-2 gap-x-4 gap-y-9 sm:grid-cols-3 lg:grid-cols-4">
          {state.products.map((product) => (
            <ProductCard
              key={product.id}
              product={product}
              onAdd={(item, variant) => addToCart(toCartItem(item, variant))}
            />
          ))}
        </div>
      ) : (
        <div className="rounded-[12px] border border-[#E5E2DA] bg-white dark:border-[#23252B] dark:bg-[#171920] p-12 text-center space-y-4">
          <p className="text-base font-bold text-black dark:text-white">
            New {state.name} collector figures are dropping soon.
          </p>
          <p className="text-xs text-[#59595B] dark:text-[#A0A0A8] max-w-md mx-auto">
            There are currently no active listings in the {state.name} archive. Explore all available statues and chibi drops in the store.
          </p>
          <div className="flex flex-wrap items-center justify-center gap-3 pt-2">
            <Link
              to="/shop"
              className="inline-flex items-center gap-2 rounded-full bg-[#FF640A] px-6 py-2.5 text-xs font-bold text-black hover:bg-[#E05200] transition-colors"
            >
              <span>Shop All Figures</span>
              <ArrowRight size={14} />
            </Link>
            <Link
              to="/series"
              className="inline-flex items-center gap-2 rounded-full border border-[#E5E2DA] px-6 py-2.5 text-xs font-bold text-black hover:border-[#FF640A] hover:text-[#FF640A] dark:border-[#2E313D] dark:text-white transition-colors"
            >
              <span>Back to The Drop</span>
            </Link>
          </div>
        </div>
      )}
    </Page>
  );
}

function BrandWordmark({ name }) {
  const initials = String(name || "AS")
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .map((w) => w[0]?.toUpperCase() || "")
    .join("");
  return (
    <div className="flex h-full w-full flex-col items-center justify-center bg-[#FBF9F3] px-5 text-center dark:bg-[#1E212B]">
      <div className="flex items-center gap-2.5">
        <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-[6px] bg-[#FF640A] font-display text-sm font-extrabold tracking-tight text-black">
          {initials}
        </span>
        <span className="font-display text-lg font-extrabold uppercase tracking-[0.06em] text-[#141519] dark:text-white">
          {name}
        </span>
      </div>
      <span className="mt-2 text-[9px] font-bold uppercase tracking-[0.22em] text-[#8E8774]">
        Official Licensed Studio
      </span>
    </div>
  );
}

export function BrowsePage({ type }) {
  const { categories, brands, loading, error } = useCatalogue();
  const navigate = useNavigate();
  const [failedBrandIds, setFailedBrandIds] = useState({});

  if (loading) return <Loading />;

  const items = type === "categories" ? categories : brands;
  const label = type === "categories" ? "Categories" : "Brands & Studios";

  return (
    <Page
      eyebrow="Index"
      title={label}
      subtitle={`Explore Anteiku's comprehensive catalog of ${label.toLowerCase()}.`}
    >
      {error && <Notice>{error}</Notice>}

      <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-4">
        {items.map((item, idx) => {
          const isCategory = type === "categories";
          const rawImg = isCategory ? item.imageUrl : item.logoUrl;
          const isRealBrandLogo =
            !isCategory &&
            Boolean(rawImg) &&
            !rawImg.startsWith("data:image/svg+xml") &&
            !rawImg.startsWith("/images/products/") &&
            !rawImg.startsWith("/images/brands/") &&
            rawImg !== "/images/hero-banner.jpg" &&
            !failedBrandIds[item.id];

          const fallback = isCategory ? categoryFallbackImage(item, idx) : null;
          const cardImg = isCategory
            ? rawImg && !rawImg.startsWith("data:image/svg+xml")
              ? rawImg
              : fallback
            : rawImg;

          return (
            <button
              key={item.id}
              onClick={() =>
                navigate(`/shop?${isCategory ? "category" : "brand"}=${item.id}`)
              }
              className="group overflow-hidden rounded-md border border-[#E2E4E9] bg-white text-left transition-all hover:border-[#F47521] hover:shadow-lg hover:shadow-[#F47521]/10 dark:border-[#23252B] dark:bg-[#141519] dark:hover:border-[#F47521] cursor-pointer flex flex-col"
            >
              {isCategory ? (
                <div className="relative aspect-[16/10] w-full overflow-hidden bg-white dark:bg-[#1C1F28] p-2">
                  <img
                    src={cardImg}
                    alt={item.name}
                    loading="lazy"
                    className="h-full w-full object-contain transition-transform duration-500 group-hover:scale-105"
                    onError={(e) => {
                      if (fallback && e.currentTarget.src !== fallback) {
                        e.currentTarget.src = fallback;
                      }
                    }}
                  />
                  <span className="absolute top-2.5 left-2.5 rounded bg-black/80 px-2 py-0.5 text-[9px] font-extrabold uppercase tracking-[0.14em] text-[#2ABDBB]">
                    Category
                  </span>
                </div>
              ) : (
                <div className="relative aspect-[16/10] w-full overflow-hidden border-b border-[#E2E4E9] bg-white dark:border-[#23252B]">
                  {isRealBrandLogo ? (
                    <img
                      src={cardImg}
                      alt={item.name}
                      loading="lazy"
                      className="h-full w-full object-contain p-5 transition-transform duration-300 group-hover:scale-105"
                      onError={() =>
                        setFailedBrandIds((prev) => ({ ...prev, [item.id]: true }))
                      }
                    />
                  ) : (
                    <BrandWordmark name={item.name} />
                  )}
                  <span className="absolute top-2.5 left-2.5 rounded bg-black/80 px-2 py-0.5 text-[9px] font-extrabold uppercase tracking-[0.14em] text-[#2ABDBB]">
                    Official Studio
                  </span>
                </div>
              )}

              <div className="p-5 flex-1 flex flex-col justify-between">
                <div>
                  <p className="text-base font-extrabold text-[#141519] dark:text-white group-hover:text-[#F47521] transition-colors">
                    {item.name}
                  </p>
                  <p className="mt-1.5 text-xs leading-relaxed text-[#59595B] dark:text-[#A0A0A8] line-clamp-2">
                    {item.description || `Shop authentic anime collectibles from ${item.name}.`}
                  </p>
                </div>
                <span className="mt-4 inline-flex items-center gap-1.5 text-xs font-extrabold uppercase tracking-wider text-[#F47521] group-hover:translate-x-1 transition-transform">
                  <span>Explore Collection →</span>
                </span>
              </div>
            </button>
          );
        })}
      </div>

      {!items.length && (
        <p className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-12 text-center text-xs text-zinc-500 dark:text-zinc-400">
          No {label.toLowerCase()} are currently listed.
        </p>
      )}
    </Page>
  );
}

/* =========================================================================
   9. ORDERS PAGES
   ========================================================================= */
const orderDate = (value) =>
  value
    ? new Date(value).toLocaleDateString(undefined, {
        year: "numeric",
        month: "short",
        day: "numeric",
      })
    : "Date unavailable";

const OrderStatus = ({ status }) => (
  <span className="inline-flex border border-zinc-950 bg-zinc-950 text-white dark:border-white dark:bg-white dark:text-zinc-950 px-2.5 py-0.5 text-[9px] font-bold uppercase tracking-wider">
    {status ? status.replaceAll("_", " ") : "Status unavailable"}
  </span>
);

const OrderItems = ({ items }) =>
  items?.length ? (
    <div className="divide-y divide-zinc-200 border border-zinc-200 bg-white dark:divide-zinc-800 dark:border-zinc-800 dark:bg-zinc-950 mt-4">
      {items.map((item, index) => (
        <div key={item.id ?? index} className="flex items-center gap-4 p-4">
          <img
            src={item.productImageUrl || ANTEIKU_FALLBACK_IMAGE}
            alt={item.productName || ""}
            onError={(e) => {
              e.currentTarget.src = ANTEIKU_FALLBACK_IMAGE;
            }}
            className="h-16 w-14 shrink-0 border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 object-cover"
          />
          <div className="min-w-0 flex-1">
            <p className="text-sm font-bold text-zinc-950 dark:text-white truncate">
              {item.productName || "Product information unavailable"}
            </p>
            {(item.variantName || item.variantSku) && (
              <p className="text-xs text-zinc-500 dark:text-zinc-400 mt-0.5">
                {item.variantName || item.variantSku}
              </p>
            )}
            <p className="text-xs text-zinc-500 dark:text-zinc-400 mt-0.5">
              Qty: {item.quantity ?? 1} · {item.unitPrice != null && money(item.unitPrice)}
            </p>
          </div>
          <div className="shrink-0 text-right">
            <span className="text-xs font-bold text-zinc-950 dark:text-white font-mono">
              {item.subTotal != null ? money(item.subTotal) : "—"}
            </span>
          </div>
        </div>
      ))}
    </div>
  ) : (
    <p className="text-xs text-zinc-500 dark:text-zinc-400">No items listed in this order record.</p>
  );

export function OrdersPage() {
  const { user } = useContext(StoreContext);
  const location = useLocation();
  const [orders, setOrders] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    if (user) {
      accountApi.orders().then(setOrders).catch((err) => setError(messageFrom(err)));
    }
  }, [user]);

  if (!user) {
    return (
      <Navigate
        to={`/login?returnTo=${encodeURIComponent(`${location.pathname}${location.search}`)}`}
        replace
        state={{ notice: "Sign in to view your orders." }}
      />
    );
  }

  if (error) {
    return (
      <Page eyebrow="Account" title="Order History">
        <Notice>{error}</Notice>
      </Page>
    );
  }
  if (!orders) return <Loading />;

  return (
    <Page
      eyebrow="Account"
      title="Order History"
      subtitle="Track your confirmed dispatches and previous acquisitions."
      actions={
        <Link
          to="/shop"
          className="text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white hover:underline underline-offset-4"
        >
          Explore Collection →
        </Link>
      }
    >
      {orders.length ? (
        <div className="space-y-4">
          {orders.map((order) => (
            <article
              key={order.id}
              className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-5 sm:p-6 transition-colors hover:border-zinc-950 dark:hover:border-zinc-200"
            >
              <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                <div>
                  <span className="text-[10px] uppercase tracking-wider text-zinc-500 dark:text-zinc-400 font-semibold">
                    Placed {orderDate(order.orderDate)}
                  </span>
                  <h2 className="text-base font-bold text-zinc-950 dark:text-white mt-1">
                    {order.orderNumber != null ? `Order #${order.orderNumber}` : `Record #${order.id}`}
                  </h2>
                </div>

                <div className="flex flex-wrap items-center gap-4">
                  <OrderStatus status={order.status} />
                  <div className="sm:text-right">
                    <span className="text-[10px] uppercase tracking-wider text-zinc-500 dark:text-zinc-400 block font-semibold">
                      Total
                    </span>
                    <span className="text-sm font-bold text-zinc-950 dark:text-white">
                      {order.totalAmount != null ? money(order.totalAmount) : "—"}
                    </span>
                  </div>
                  <Link
                    to={`/orders/${order.id}`}
                    className="border border-zinc-200 bg-white px-4 py-2 text-xs font-bold uppercase tracking-wider text-zinc-950 hover:border-zinc-950 dark:border-zinc-800 dark:bg-zinc-950 dark:text-white dark:hover:border-zinc-200 transition-colors"
                  >
                    View Details
                  </Link>
                </div>
              </div>
            </article>
          ))}
        </div>
      ) : (
        <div className="border border-zinc-200 bg-zinc-50 dark:border-zinc-800 dark:bg-zinc-900 p-16 text-center">
          <p className="text-base font-bold text-zinc-950 dark:text-white">
            No order records found
          </p>
          <p className="mt-1 text-xs text-zinc-500 dark:text-zinc-400">
            Orders placed with your account will appear here.
          </p>
          <Link
            to="/shop"
            className="mt-6 inline-flex items-center gap-2 border border-zinc-950 bg-zinc-950 px-6 py-3 text-xs font-bold uppercase tracking-widest text-white hover:bg-zinc-800 dark:border-white dark:bg-white dark:text-zinc-950 dark:hover:bg-zinc-200 transition-colors"
          >
            <span>Explore Collection</span>
            <ArrowRight size={14} />
          </Link>
        </div>
      )}
    </Page>
  );
}

export function OrderPage() {
  const { id } = useParams();
  const { user } = useContext(StoreContext);
  const location = useLocation();
  const [order, setOrder] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    if (user) {
      accountApi
        .order(id)
        .then((loaded) => {
          if (active) setOrder(loaded);
        })
        .catch((err) => {
          if (active) setError(messageFrom(err));
        });
    }
    return () => { active = false; };
  }, [id, user]);

  if (!user) {
    return (
      <Navigate
        to={`/login?returnTo=${encodeURIComponent(`${location.pathname}${location.search}`)}`}
        replace
        state={{ notice: "Sign in to view this order." }}
      />
    );
  }

  if (error) {
    return (
      <Page eyebrow="Account" title="Order Record Error">
        <Notice>{error}</Notice>
        <Link to="/orders" className="text-xs uppercase tracking-wider text-zinc-950 dark:text-white underline font-bold">
          ← Back to Orders
        </Link>
      </Page>
    );
  }

  if (!order || String(order.id) !== String(id)) return <Loading />;

  return (
    <Page
      eyebrow="Order Record"
      title={order.orderNumber != null ? `Order #${order.orderNumber}` : "Order Details"}
      subtitle={`Placed on ${orderDate(order.orderDate)}`}
      actions={
        <Link
          to="/orders"
          className="text-xs font-bold uppercase tracking-wider text-zinc-950 dark:text-white hover:underline underline-offset-4"
        >
          ← Back to Orders
        </Link>
      }
    >
      <div className="border border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-950 p-6 sm:p-8 max-w-3xl space-y-6">
        <div className="flex items-center justify-between border-b border-zinc-200 dark:border-zinc-800 pb-4">
          <span className="text-xs font-mono text-zinc-500 dark:text-zinc-400">
            Record ID: {order.id}
          </span>
          <OrderStatus status={order.status} />
        </div>

        <div>
          <h3 className="text-sm font-bold text-zinc-950 dark:text-white uppercase tracking-wider">
            Purchased Items
          </h3>
          <OrderItems items={order.orderItems} />
        </div>

        <div className="border-t border-zinc-200 dark:border-zinc-800 pt-4 space-y-1.5 text-xs">
          <h3 className="text-sm font-bold text-zinc-950 dark:text-white uppercase tracking-wider pb-1">
            Shipping Destination
          </h3>
          <p className="whitespace-pre-line text-zinc-500 dark:text-zinc-400 leading-relaxed">
            {order.shippingAddress || "Shipping coordinates not provided."}
          </p>
        </div>

        <div className="border-t border-zinc-200 dark:border-zinc-800 pt-4 space-y-2 text-xs">
          <div className="flex justify-between text-zinc-500 dark:text-zinc-400">
            <span>Subtotal</span>
            <span className="font-bold text-zinc-950 dark:text-white">{money(order.subTotal)}</span>
          </div>
          {order.shippingFee != null && (
            <div className="flex justify-between text-zinc-500 dark:text-zinc-400">
              <span>Shipping Fee</span>
              <span className="font-bold text-zinc-950 dark:text-white">{money(order.shippingFee)}</span>
            </div>
          )}
          {order.discountAmount != null && (
            <div className="flex justify-between text-zinc-950 dark:text-white font-semibold">
              <span>Discount</span>
              <span>-{money(order.discountAmount)}</span>
            </div>
          )}
          <div className="flex justify-between text-sm font-bold text-zinc-950 dark:text-white pt-2 border-t border-zinc-200 dark:border-zinc-800">
            <span>Total Amount</span>
            <span className="font-extrabold">{money(order.totalAmount)}</span>
          </div>
        </div>
      </div>
    </Page>
  );
}

/* =========================================================================
   10. ACCOUNT & WISHLIST FALLBACK EXPORTS
   ========================================================================= */
export function AccountPage() {
  const { user } = useContext(StoreContext);
  if (!user) return <Navigate to="/login?returnTo=/account" replace />;
  return <Navigate to="/account" replace />;
}

export function WishlistPage() {
  const { user } = useContext(StoreContext);
  if (!user) return <Navigate to="/login?returnTo=/wishlist" replace />;
  return <Navigate to="/wishlist" replace />;
}
