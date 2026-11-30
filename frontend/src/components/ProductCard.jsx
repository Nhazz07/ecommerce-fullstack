/* eslint-disable react-refresh/only-export-components */
import { Check, Crown, Eye, Heart, Plus } from "lucide-react";
import { useContext, useState } from "react";
import { Link, useLocation, useNavigate } from "react-router-dom";
import { money } from "./Layout";
import { StoreContext } from "../context/StoreContext";

export const CATEGORY_IMAGE_MAP = {
  "scale figure": "/images/products/bleach-mugetsu-ichigo.jpg",
  "figure": "/images/products/bleach-vasto-lorde-ichigo.jpg",
  "statue": "/images/products/aot-eren-attack-titan-diorama.png",
  "katana": "/images/products/bleach-renji-abarai-zabimaru.jpg",
  "sword": "/images/products/bleach-renji-abarai-zabimaru.jpg",
  "blade": "/images/products/aot-levi-vs-beast-titan.jpg",
  "chibi": "/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg",
  "nendoroid": "/images/products/hxh-gon-nendoroid.jpg",
  "plush": "/images/products/hxh-killua-nendoroid.jpg",
  "apparel": "/images/products/hxh-killua-zoldyck-yoyo.jpg",
  "hoodie": "/images/products/hxh-chrollo-lucilfer.jpg",
  "shirt": "/images/products/hxh-kurapika-chain.jpg",
  "manga": "/images/products/aot-eren-mikasa-armin-diorama.jpg",
  "blu-ray": "/images/products/aot-erwin-levi-forest-statue.jpg",
  "vinyl": "/images/products/bleach-ichigo-horn-of-salvation-chibi.jpg",
  "keycap": "/images/products/hxh-adult-gon-freecss.jpg",
  "gaming": "/images/products/aot-eren-attack-titan-diorama.png",
  "pin": "/images/products/bleach-mugetsu-ichigo.jpg",
  "badge": "/images/products/bleach-mugetsu-ichigo.jpg",
  "keychain": "/images/products/bleach-renji-abarai-zabimaru.jpg",
  "charm": "/images/products/bleach-renji-abarai-zabimaru.jpg",
  "jewelry": "/images/products/hxh-kurapika-chain.jpg",
  "ring": "/images/products/hxh-kurapika-chain.jpg",
  "bag": "/images/products/hxh-chrollo-lucilfer.jpg",
  "pouch": "/images/products/hxh-chrollo-lucilfer.jpg",
  "headwear": "/images/products/hxh-killua-zoldyck-yoyo.jpg",
  "cap": "/images/products/hxh-killua-zoldyck-yoyo.jpg",
  "phone": "/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg",
  "tech": "/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg",
  "watch": "/images/products/hxh-adult-gon-freecss.jpg",
  "timepiece": "/images/products/hxh-adult-gon-freecss.jpg",
  "desk": "/images/products/aot-erwin-levi-forest-statue.jpg",
  "stationery": "/images/products/aot-eren-mikasa-armin-diorama.jpg",
};

const ALL_PRODUCT_IMAGES = [
  "/images/products/bleach-vasto-lorde-ichigo.jpg",
  "/images/products/bleach-renji-abarai-zabimaru.jpg",
  "/images/products/bleach-mugetsu-ichigo.jpg",
  "/images/products/bleach-ichigo-horn-of-salvation-chibi.jpg",
  "/images/products/hxh-kurapika-chain.jpg",
  "/images/products/hxh-chrollo-lucilfer.jpg",
  "/images/products/hxh-killua-zoldyck-yoyo.jpg",
  "/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg",
  "/images/products/hxh-adult-gon-freecss.jpg",
  "/images/products/hxh-gon-nendoroid.jpg",
  "/images/products/hxh-killua-nendoroid.jpg",
  "/images/products/aot-eren-mikasa-armin-diorama.jpg",
  "/images/products/aot-eren-attack-titan-diorama.png",
  "/images/products/aot-levi-vs-beast-titan.jpg",
  "/images/products/aot-erwin-levi-forest-statue.jpg",
];

const SERIES_IMAGE_POOL = [
  "/images/products/bleach-mugetsu-ichigo.jpg",
  "/images/products/hxh-adult-gon-freecss.jpg",
  "/images/products/aot-eren-attack-titan-diorama.png",
  "/images/products/bleach-vasto-lorde-ichigo.jpg",
  "/images/products/aot-levi-vs-beast-titan.jpg",
  "/images/products/hxh-chrollo-lucilfer.jpg",
];

export const seriesFallbackImage = (name = "", id = 0) => {
  const n = String(name).toLowerCase();
  if (n.includes("bleach")) return "/images/products/bleach-mugetsu-ichigo.jpg";
  if (n.includes("hunter")) return "/images/products/hxh-adult-gon-freecss.jpg";
  if (n.includes("titan")) return "/images/products/aot-eren-attack-titan-diorama.png";
  if (n.includes("berserk")) return "/images/products/bleach-vasto-lorde-ichigo.jpg";
  if (n.includes("demon")) return "/images/products/bleach-renji-abarai-zabimaru.jpg";
  if (n.includes("ghoul")) return "/images/products/hxh-chrollo-lucilfer.jpg";
  if (n.includes("jujutsu")) return "/images/products/hxh-killua-zoldyck-yoyo.jpg";
  if (n.includes("chainsaw")) return "/images/products/aot-levi-vs-beast-titan.jpg";
  if (n.includes("naruto")) return "/images/products/hxh-kurapika-chain.jpg";
  if (n.includes("one piece")) return "/images/products/aot-eren-mikasa-armin-diorama.jpg";
  if (n.includes("evangelion")) return "/images/products/aot-erwin-levi-forest-statue.jpg";
  if (n.includes("fullmetal")) return "/images/products/hxh-gon-nendoroid.jpg";
  return SERIES_IMAGE_POOL[Math.abs(Number(id) || 0) % SERIES_IMAGE_POOL.length];
};

export const brandFallbackImage = () => null;

export const ANTEIKU_FALLBACK_IMAGE = "/images/products/bleach-vasto-lorde-ichigo.jpg";

export const categoryFallbackImage = (productOrName, fallbackIndex = 0) => {
  const text =
    typeof productOrName === "string"
      ? productOrName.toLowerCase()
      : `${productOrName?.categoryName || ""} ${productOrName?.name || ""}`.toLowerCase();

  for (const [keyword, img] of Object.entries(CATEGORY_IMAGE_MAP)) {
    if (text.includes(keyword)) return img;
  }

  const idNum = Number(productOrName?.id ?? fallbackIndex ?? 0);
  const hash =
    idNum ||
    [...text].reduce((acc, ch) => (acc * 31 + ch.charCodeAt(0)) % 997, 7);
  return ALL_PRODUCT_IMAGES[Math.abs(hash) % ALL_PRODUCT_IMAGES.length];
};

export const imageOf = (product) => {
  const images = product?.productImages;
  if (images && images.length > 0) {
    const sorted = [...images].sort((a, b) => (a.displayOrder || 0) - (b.displayOrder || 0));
    const url = sorted[0]?.imageUrl;
    if (url && !url.startsWith("data:image/svg+xml")) {
      return url;
    }
  }
  return categoryFallbackImage(product);
};

export function ProductStatusBadge({ status, isNew, isLimited }) {
  if (status === "INACTIVE" || status === "UNAVAILABLE") {
    return (
      <span className="inline-flex h-6 items-center rounded-[6px] bg-[#D8D8D8] px-2 text-[11px] font-bold uppercase tracking-[0.4px] text-black dark:bg-[#262933] dark:text-[#A0A0A8]">
        Archived
      </span>
    );
  }
  if (status === "OUT_OF_STOCK") {
    return (
      <span className="inline-flex h-6 items-center rounded-[6px] bg-[#D8D8D8] px-2 text-[11px] font-bold uppercase tracking-[0.4px] text-black dark:bg-[#262933] dark:text-white">
        Sold Out
      </span>
    );
  }
  return (
    <div className="flex flex-wrap items-center gap-1">
      {isLimited && (
        <span className="inline-flex h-6 items-center gap-1 rounded-[6px] bg-[#D8D8D8] px-2 text-[11px] font-bold uppercase leading-none tracking-[0.4px] text-black dark:bg-[#262933] dark:text-white">
          <Crown size={11} strokeWidth={2.2} />
          Exclusive
        </span>
      )}
      {isNew && (
        <span className="inline-flex h-6 items-center rounded-[6px] bg-[#D8D8D8] px-2 text-[11px] font-bold uppercase leading-none tracking-[0.4px] text-black dark:bg-[#262933] dark:text-white">
          New Drop
        </span>
      )}
    </div>
  );
}

export function ProductCardSkeleton() {
  return (
    <div className="flex flex-col rounded-[8px] bg-white p-3.5 dark:bg-[#171920]">
      <div className="flex justify-between mb-3">
        <div className="skeleton-shimmer h-6 w-20 rounded-[6px]" />
        <div className="skeleton-shimmer h-6 w-6 rounded-full" />
      </div>
      <div className="skeleton-shimmer aspect-square w-full rounded-[6px]" />
      <div className="mt-4 flex flex-col items-center space-y-2">
        <div className="skeleton-shimmer h-4 w-4/5 rounded" />
        <div className="skeleton-shimmer h-4 w-16 rounded" />
      </div>
    </div>
  );
}

export function ProductCard({ product, onAdd }) {
  const [added, setAdded] = useState(false);
  const [wishBusy, setWishBusy] = useState(false);
  const { user, wishlists, isWishlisted, addWishlistProduct, removeWishlistProduct, openQuickView, showToast } =
    useContext(StoreContext);
  const navigate = useNavigate();
  const location = useLocation();

  const variants = product.productVariants || [];
  const primaryVariant = variants[0] || null;
  const unavailable = product.status !== "ACTIVE" || variants.length === 0;
  const needsOptions = !unavailable && variants.length > 1;
  const wished = isWishlisted(product.id);

  const isLimited =
    product.name?.toLowerCase().includes("limited") ||
    product.name?.toLowerCase().includes("exclusive") ||
    Number(product.id) % 2 === 1;
  const isNew = Number(product.id) % 3 === 0;
  const fallbackImg = categoryFallbackImage(product);

  const toggleWish = async (e) => {
    e.preventDefault();
    e.stopPropagation();
    if (!user) {
      const returnTo = `${location.pathname}${location.search}${location.hash}`;
      navigate(`/login?returnTo=${encodeURIComponent(returnTo)}`, {
        state: { notice: "Sign in to save products to your wishlist." },
      });
      return;
    }
    if (wishBusy) return;
    setWishBusy(true);
    try {
      if (wished) {
        const list = wishlists?.find((entry) =>
          (entry.productIds || []).some((id) => String(id) === String(product.id))
        );
        if (!list) throw new Error("Your wishlist is still loading. Please try again shortly.");
        await removeWishlistProduct(list.id, product.id);
        showToast(product.name, "info", "Removed from Wishlist");
      } else {
        const result = await addWishlistProduct(product.id);
        showToast(product.name, "success", result.alreadySaved ? "Already Saved" : "Saved to Wishlist");
      }
    } catch (error) {
      showToast(error.message || "Could not update your wishlist.", "error", "Wishlist Notice");
    } finally {
      setWishBusy(false);
    }
  };

  const handleQuickPlus = (e) => {
    e.preventDefault();
    e.stopPropagation();
    if (unavailable) return;
    if (needsOptions) {
      if (openQuickView) openQuickView(product);
      else navigate(`/product/${product.id}`);
      return;
    }
    if (primaryVariant && onAdd) {
      onAdd(product, { ...primaryVariant, selectedQuantity: 1 });
      setAdded(true);
      window.setTimeout(() => setAdded(false), 1800);
    }
  };

  const handleQuickView = (e) => {
    e.preventDefault();
    e.stopPropagation();
    if (openQuickView) openQuickView(product);
  };

  return (
    <article className="group relative flex flex-col rounded-[8px] bg-white p-3.5 transition-transform duration-200 hover:-translate-y-0.5 dark:bg-[#171920]">
      {/* Exact Crunchyroll Store Top Row: #D8D8D8 24px Badges + #FBF9F3/#FF640A Circle (+) */}
      <div className="mb-2.5 flex min-h-[24px] items-center justify-between gap-2">
        <ProductStatusBadge
          status={unavailable ? "UNAVAILABLE" : undefined}
          isNew={isNew}
          isLimited={isLimited}
        />

        {!unavailable && (
          <button
            type="button"
            onClick={handleQuickPlus}
            aria-label={needsOptions ? `Choose options for ${product.name}` : `Quick add ${product.name} to bag`}
            title={needsOptions ? "Select Edition" : "Quick Add to Bag"}
            className={`flex h-6 w-6 shrink-0 items-center justify-center rounded-full border-[1.5px] transition-all duration-150 ${
              added
                ? "border-[#2ABDBB] bg-[#2ABDBB] text-black"
                : "border-[#FF640A] bg-[#FBF9F3] text-[#FF640A] hover:bg-[#FF640A] hover:text-white dark:bg-[#22252E]"
            }`}
          >
            {added ? <Check size={12} strokeWidth={2.8} /> : <Plus size={13} strokeWidth={2.5} />}
          </button>
        )}
      </div>

      {/* Product Image Area — Crisp White Background like Crunchyroll Store */}
      <div className="relative aspect-square w-full overflow-hidden rounded-[6px] bg-white">
        <Link to={`/product/${product.id}`} className="flex h-full w-full items-center justify-center p-2">
          <img
            src={imageOf(product)}
            alt={product.productImages?.[0]?.altText || product.name}
            loading="lazy"
            className="h-full w-full object-contain transition-transform duration-500 ease-out group-hover:scale-105"
            onError={(e) => {
              if (e.currentTarget.src !== fallbackImg) {
                e.currentTarget.src = fallbackImg;
              }
            }}
          />
        </Link>

        {/* Subtle Hover Quick Actions (Wishlist & Quick View) */}
        <div className="absolute right-2 bottom-2 z-10 flex items-center gap-1.5 opacity-0 translate-y-1 group-hover:opacity-100 group-hover:translate-y-0 transition-all duration-200">
          <button
            type="button"
            onClick={handleQuickView}
            aria-label={`Quick view ${product.name}`}
            title="Quick View"
            className="flex h-7 w-7 items-center justify-center rounded-full bg-black/80 text-white hover:bg-[#FF640A] hover:text-black backdrop-blur-sm transition-colors"
          >
            <Eye size={13} />
          </button>
          <button
            type="button"
            aria-label={`${wished ? "Remove" : "Save"} ${product.name} ${wished ? "from" : "to"} wishlist`}
            aria-pressed={wished}
            disabled={wishBusy}
            onClick={toggleWish}
            title={wished ? "Saved in Wishlist" : "Save to Wishlist"}
            className={`flex h-7 w-7 items-center justify-center rounded-full backdrop-blur-sm transition-colors ${
              wished
                ? "bg-[#FF640A] text-black"
                : "bg-black/80 text-white hover:bg-[#FF640A] hover:text-black"
            }`}
          >
            <Heart size={13} fill={wished ? "currentColor" : "none"} />
          </button>
        </div>
      </div>

      {/* Exact Crunchyroll Store Centered DM Sans 14px Bold Title + DM Mono 14px Price */}
      <div className="mt-3.5 flex flex-1 flex-col items-center justify-between text-center px-1">
        <Link
          to={`/product/${product.id}`}
          className="text-[14px] font-bold leading-[1.2] text-black dark:text-white group-hover:text-[#FF640A] transition-colors line-clamp-2"
        >
          {product.name}
        </Link>

        <div className="mt-2 pt-0.5">
          <span className="font-mono text-[14px] font-normal leading-[1.2] tracking-[0.4px] text-black dark:text-[#E5E5EA]">
            {money(primaryVariant?.price ?? product.price)}
          </span>
        </div>
      </div>
    </article>
  );
}
