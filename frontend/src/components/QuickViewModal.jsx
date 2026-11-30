import { ArrowRight, Check, Minus, Plus, ShoppingBag, X } from "lucide-react";
import { useContext, useEffect, useState } from "react";
import { Link } from "react-router-dom";
import { StoreContext } from "../context/StoreContext";
import { money } from "./Layout";
import { categoryFallbackImage, imageOf } from "./ProductCard";

export function QuickViewModal() {
  const { quickViewProduct, closeQuickView, addToCart } = useContext(StoreContext);
  const [selectedVariant, setSelectedVariant] = useState(null);
  const [quantity, setQuantity] = useState(1);
  const [activeImageIndex, setActiveImageIndex] = useState(0);
  const [added, setAdded] = useState(false);

  useEffect(() => {
    if (quickViewProduct) {
      setSelectedVariant(quickViewProduct.productVariants?.[0] || null);
      setQuantity(1);
      setActiveImageIndex(0);
      setAdded(false);
    }
  }, [quickViewProduct]);

  useEffect(() => {
    const handleKeyDown = (e) => {
      if (e.key === "Escape" && quickViewProduct) {
        closeQuickView();
      }
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [quickViewProduct, closeQuickView]);

  if (!quickViewProduct) return null;

  const fallbackImg = categoryFallbackImage(quickViewProduct);
  const rawImages = quickViewProduct.productImages?.filter(
    (img) => img.imageUrl && !img.imageUrl.startsWith("data:image/svg+xml")
  );
  const images = rawImages?.length
    ? rawImages
    : [{ imageUrl: imageOf(quickViewProduct), altText: quickViewProduct.name }];

  const unavailable =
    quickViewProduct.status !== "ACTIVE" || (quickViewProduct.productVariants || []).length === 0;

  const handleAdd = () => {
    if (!selectedVariant || unavailable) return;
    addToCart({
      productId: quickViewProduct.id,
      variantId: selectedVariant.id,
      name: quickViewProduct.name,
      variantName: selectedVariant.name,
      price: Number(selectedVariant.price ?? quickViewProduct.price),
      image: imageOf(quickViewProduct),
      quantity,
    });
    setAdded(true);
    setTimeout(() => setAdded(false), 2000);
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 sm:p-6"
      role="dialog"
      aria-modal="true"
      aria-label="Product quick view"
    >
      {/* Backdrop */}
      <div
        className="fixed inset-0 bg-black/75 backdrop-blur-[2px] transition-opacity"
        onClick={closeQuickView}
      />

      {/* Modal Dialog */}
      <div className="relative w-full max-w-3xl overflow-hidden rounded-md border border-[#E2E4E9] bg-white text-[#141519] shadow-2xl dark:border-[#2E313A] dark:bg-[#141519] dark:text-white">
        <button
          type="button"
          onClick={closeQuickView}
          aria-label="Close modal"
          className="absolute top-4 right-4 z-20 flex h-8 w-8 items-center justify-center rounded border border-[#E2E4E9] bg-white text-[#141519] hover:border-[#F47521] hover:text-[#F47521] dark:border-[#2E313A] dark:bg-[#23252B] dark:text-white transition-colors"
        >
          <X size={16} />
        </button>

        <div className="grid gap-8 md:grid-cols-2 p-6 sm:p-8">
          {/* Images */}
          <div className="space-y-3">
            <div className="aspect-square w-full overflow-hidden rounded border border-[#E2E4E9] bg-[#141519] dark:border-[#23252B]">
              <img
                src={images[activeImageIndex]?.imageUrl || fallbackImg}
                alt={images[activeImageIndex]?.altText || quickViewProduct.name}
                className="h-full w-full object-cover"
                onError={(e) => {
                  e.currentTarget.src = fallbackImg;
                }}
              />
            </div>

            {images.length > 1 && (
              <div className="flex gap-2 overflow-x-auto pb-1">
                {images.map((img, i) => (
                  <button
                    key={img.id || i}
                    type="button"
                    onClick={() => setActiveImageIndex(i)}
                    className={`h-16 w-16 shrink-0 overflow-hidden rounded border transition-all ${
                      i === activeImageIndex
                        ? "border-[#F47521] ring-1 ring-[#F47521]"
                        : "border-[#E2E4E9] opacity-60 hover:opacity-100 dark:border-[#23252B]"
                    }`}
                  >
                    <img
                      src={img.imageUrl}
                      alt={img.altText || ""}
                      className="h-full w-full object-cover"
                    />
                  </button>
                ))}
              </div>
            )}
          </div>

          {/* Details */}
          <div className="flex flex-col justify-between space-y-4">
            <div className="space-y-3">
              <div className="space-y-1">
                <p className="text-[10px] font-extrabold uppercase tracking-[0.18em] text-[#2ABDBB]">
                  {quickViewProduct.seriesName || quickViewProduct.brandName || "ANIME COLLECTION"}
                </p>
                <h2 className="text-xl font-extrabold tracking-tight text-[#141519] dark:text-white sm:text-2xl">
                  {quickViewProduct.name}
                </h2>
              </div>

              <div className="flex items-baseline gap-3">
                <span className="text-xl font-extrabold tracking-tight text-[#F47521]">
                  {money(selectedVariant?.price ?? quickViewProduct.price)}
                </span>
                {quickViewProduct.status === "ACTIVE" ? (
                  <span className="rounded bg-[#2ABDBB]/15 px-2 py-0.5 text-[10px] font-extrabold uppercase tracking-wider text-[#2ABDBB]">
                    In Stock
                  </span>
                ) : (
                  <span className="text-[10px] font-bold uppercase tracking-wider text-[#8A8A93]">
                    Archived
                  </span>
                )}
              </div>

              {quickViewProduct.description && (
                <p className="text-xs leading-relaxed text-[#59595B] dark:text-[#A0A0A8] line-clamp-3">
                  {quickViewProduct.description}
                </p>
              )}

              {/* Variants */}
              {quickViewProduct.productVariants && quickViewProduct.productVariants.length > 1 && (
                <div className="space-y-2 pt-2">
                  <label className="text-[10px] font-extrabold uppercase tracking-[0.16em] text-[#141519] dark:text-white">
                    Select Edition / Option
                  </label>
                  <div className="flex flex-wrap gap-2">
                    {quickViewProduct.productVariants.map((v) => (
                      <button
                        key={v.id}
                        type="button"
                        onClick={() => setSelectedVariant(v)}
                        className={`rounded px-3 py-2 text-xs font-bold uppercase tracking-wider transition-all ${
                          selectedVariant?.id === v.id
                            ? "bg-[#F47521] text-black border border-[#F47521]"
                            : "bg-transparent text-[#141519] border border-[#E2E4E9] hover:border-[#F47521] dark:text-white dark:border-[#2E313A] dark:hover:border-[#F47521]"
                        }`}
                      >
                        {v.name}
                      </button>
                    ))}
                  </div>
                </div>
              )}
            </div>

            {/* Stepper & Add Button */}
            <div className="space-y-3 pt-4 border-t border-[#E2E4E9] dark:border-[#23252B]">
              {!unavailable ? (
                <div className="flex items-center gap-3">
                  <div className="flex h-11 items-center rounded border border-[#E2E4E9] bg-[#F7F7F9] dark:border-[#2E313A] dark:bg-[#23252B]">
                    <button
                      type="button"
                      aria-label="Decrease quantity"
                      disabled={quantity === 1}
                      onClick={() => setQuantity((q) => Math.max(1, q - 1))}
                      className="px-3 h-full flex items-center justify-center text-[#8A8A93] hover:text-[#F47521] disabled:opacity-30"
                    >
                      <Minus size={14} />
                    </button>
                    <span className="w-8 text-center text-xs font-bold tabular-nums text-[#141519] dark:text-white">
                      {quantity}
                    </span>
                    <button
                      type="button"
                      aria-label="Increase quantity"
                      onClick={() => setQuantity((q) => q + 1)}
                      className="px-3 h-full flex items-center justify-center text-[#8A8A93] hover:text-[#F47521]"
                    >
                      <Plus size={14} />
                    </button>
                  </div>

                  <button
                    type="button"
                    onClick={handleAdd}
                    className={`flex h-11 flex-1 items-center justify-center gap-2 rounded text-xs font-extrabold uppercase tracking-widest transition-colors ${
                      added
                        ? "bg-[#2ABDBB] text-black"
                        : "bg-[#F47521] text-black hover:bg-[#FF8533]"
                    }`}
                  >
                    {added ? (
                      <>
                        <Check size={15} strokeWidth={2.5} />
                        <span>Added to Bag</span>
                      </>
                    ) : (
                      <>
                        <ShoppingBag size={14} strokeWidth={2.2} />
                        <span>Add to Bag</span>
                      </>
                    )}
                  </button>
                </div>
              ) : (
                <div className="flex h-11 items-center justify-center rounded border border-[#E2E4E9] bg-[#F7F7F9] text-xs font-bold uppercase tracking-widest text-[#8A8A93] dark:border-[#23252B] dark:bg-[#1B1D22]">
                  Item Unavailable
                </div>
              )}

              <Link
                to={`/product/${quickViewProduct.id}`}
                onClick={closeQuickView}
                className="flex items-center justify-center gap-1.5 text-xs font-extrabold uppercase tracking-wider text-[#F47521] hover:underline py-1"
              >
                <span>View Complete Product Details</span>
                <ArrowRight size={13} />
              </Link>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
