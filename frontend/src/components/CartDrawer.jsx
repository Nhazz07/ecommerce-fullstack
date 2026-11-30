import { ArrowRight, Minus, Plus, ShoppingBag, Trash2, X } from "lucide-react";
import { useContext, useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";
import { StoreContext } from "../context/StoreContext";
import { money } from "./Layout";
import { ANTEIKU_FALLBACK_IMAGE, categoryFallbackImage } from "./ProductCard";

const FREE_SHIPPING_THRESHOLD = 150;

export function CartDrawer() {
  const { isCartDrawerOpen, closeCartDrawer, cart, updateQuantity, removeFromCart, user } =
    useContext(StoreContext);
  const navigate = useNavigate();

  const count = cart.reduce((sum, item) => sum + item.quantity, 0);
  const total = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
  const remainingForFreeShipping = Math.max(0, FREE_SHIPPING_THRESHOLD - total);
  const progressPercent = Math.min(100, (total / FREE_SHIPPING_THRESHOLD) * 100);

  useEffect(() => {
    const handleKeyDown = (e) => {
      if (e.key === "Escape" && isCartDrawerOpen) {
        closeCartDrawer();
      }
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [isCartDrawerOpen, closeCartDrawer]);

  useEffect(() => {
    if (isCartDrawerOpen) {
      document.body.style.overflow = "hidden";
    } else {
      document.body.style.overflow = "";
    }
    return () => {
      document.body.style.overflow = "";
    };
  }, [isCartDrawerOpen]);

  if (!isCartDrawerOpen) return null;

  const handleCheckout = () => {
    closeCartDrawer();
    if (user) {
      navigate("/checkout");
    } else {
      navigate("/login?returnTo=/checkout", {
        state: { notice: "Sign in or create an account to continue to checkout." },
      });
    }
  };

  const handleViewBag = () => {
    closeCartDrawer();
    navigate("/cart");
  };

  return (
    <div
      className="fixed inset-0 z-50 overflow-hidden"
      role="dialog"
      aria-modal="true"
      aria-label="Shopping bag drawer"
    >
      {/* Backdrop */}
      <div
        className="fixed inset-0 bg-black/70 backdrop-blur-[2px] transition-opacity duration-200"
        onClick={closeCartDrawer}
      />

      <div className="fixed inset-y-0 right-0 flex max-w-full pl-10">
        <div className="w-screen max-w-md border-l border-[#E2E4E9] bg-white text-[#141519] dark:border-[#23252B] dark:bg-[#141519] dark:text-white flex flex-col shadow-2xl">
          {/* Header */}
          <div className="flex items-center justify-between border-b border-[#E2E4E9] px-6 py-5 dark:border-[#23252B]">
            <div className="flex items-baseline gap-2">
              <h2 className="text-sm font-extrabold uppercase tracking-[0.14em] text-[#141519] dark:text-white">
                Shopping Bag
              </h2>
              <span className="text-xs font-bold text-[#F47521]">({count})</span>
            </div>
            <button
              type="button"
              onClick={closeCartDrawer}
              aria-label="Close bag drawer"
              className="text-[#8A8A93] hover:text-[#F47521] transition-colors p-1"
            >
              <X size={20} />
            </button>
          </div>

          {/* Complimentary Shipping Progress */}
          <div className="border-b border-[#E2E4E9] bg-[#F7F7F9] px-6 py-3.5 dark:border-[#23252B] dark:bg-black/40">
            {remainingForFreeShipping > 0 ? (
              <p className="text-xs text-[#59595B] dark:text-[#D0D0D6] font-medium">
                Add <span className="font-extrabold text-[#F47521]">{money(remainingForFreeShipping)}</span> more for free express shipping.
              </p>
            ) : (
              <p className="text-xs font-extrabold text-[#2ABDBB]">
                ✓ Free express shipping unlocked!
              </p>
            )}
            <div className="mt-2 h-1.5 w-full overflow-hidden rounded-full bg-[#E2E4E9] dark:bg-[#23252B]">
              <div
                className="h-full bg-[#F47521] transition-all duration-300"
                style={{ width: `${progressPercent}%` }}
              />
            </div>
          </div>

          {/* Cart Items List */}
          <div className="flex-1 overflow-y-auto px-6 py-4 divide-y divide-[#E2E4E9] dark:divide-[#23252B]">
            {cart.length === 0 ? (
              <div className="flex h-full flex-col items-center justify-center text-center py-12">
                <div className="flex h-14 w-14 items-center justify-center rounded-md border border-[#F47521]/40 bg-[#F47521]/10 text-[#F47521]">
                  <ShoppingBag size={24} strokeWidth={2} />
                </div>
                <h3 className="mt-4 text-base font-extrabold text-[#141519] dark:text-white">
                  Your bag is empty
                </h3>
                <p className="mt-1 max-w-xs text-xs leading-relaxed text-[#59595B] dark:text-[#A0A0A8]">
                  Explore official anime pins, keychains, jewelry, bags, and collector drops.
                </p>
                <button
                  type="button"
                  onClick={() => {
                    closeCartDrawer();
                    navigate("/shop");
                  }}
                  className="mt-6 rounded bg-[#F47521] px-6 py-2.5 text-xs font-extrabold uppercase tracking-widest text-black hover:bg-[#FF8533] transition-colors"
                >
                  Shop Anime Gear
                </button>
              </div>
            ) : (
              cart.map((item) => (
                <div key={item.variantId} className="flex gap-4 py-4">
                  {/* Item Image */}
                  <div className="h-24 w-20 shrink-0 overflow-hidden rounded border border-[#E2E4E9] bg-[#141519] dark:border-[#23252B]">
                    <img
                      src={item.image || categoryFallbackImage(item.name)}
                      alt={item.name}
                      className="h-full w-full object-cover"
                      onError={(e) => {
                        e.currentTarget.src = ANTEIKU_FALLBACK_IMAGE;
                      }}
                    />
                  </div>

                  {/* Item Details */}
                  <div className="flex flex-1 flex-col justify-between">
                    <div>
                      <div className="flex items-start justify-between gap-2">
                        <Link
                          to={`/product/${item.productId}`}
                          onClick={closeCartDrawer}
                          className="text-xs font-bold text-[#141519] dark:text-white hover:text-[#F47521] line-clamp-1 transition-colors"
                        >
                          {item.name}
                        </Link>
                        <button
                          type="button"
                          aria-label={`Remove ${item.name}`}
                          onClick={() => removeFromCart(item.variantId)}
                          className="text-[#8A8A93] hover:text-[#F47521] transition-colors p-0.5"
                        >
                          <Trash2 size={14} />
                        </button>
                      </div>

                      {item.variantName && (
                        <p className="text-[11px] text-[#2ABDBB] mt-0.5 font-semibold">
                          {item.variantName}
                        </p>
                      )}
                    </div>

                    <div className="flex items-center justify-between pt-2">
                      {/* Quantity Stepper */}
                      <div className="flex items-center rounded border border-[#E2E4E9] bg-[#F7F7F9] dark:border-[#2E313A] dark:bg-[#23252B]">
                        <button
                          type="button"
                          aria-label="Decrease quantity"
                          onClick={() => updateQuantity(item.variantId, item.quantity - 1)}
                          className="px-2 py-1 text-[#8A8A93] hover:text-[#F47521] transition-colors"
                        >
                          <Minus size={12} />
                        </button>
                        <span className="w-6 text-center text-xs font-bold tabular-nums text-[#141519] dark:text-white">
                          {item.quantity}
                        </span>
                        <button
                          type="button"
                          aria-label="Increase quantity"
                          onClick={() => updateQuantity(item.variantId, item.quantity + 1)}
                          className="px-2 py-1 text-[#8A8A93] hover:text-[#F47521] transition-colors"
                        >
                          <Plus size={12} />
                        </button>
                      </div>

                      <span className="text-xs font-extrabold text-[#141519] dark:text-white">
                        {money(item.price * item.quantity)}
                      </span>
                    </div>
                  </div>
                </div>
              ))
            )}
          </div>

          {/* Footer */}
          {cart.length > 0 && (
            <div className="border-t border-[#E2E4E9] bg-white p-6 space-y-4 dark:border-[#23252B] dark:bg-[#141519]">
              <div className="space-y-1.5">
                <div className="flex justify-between text-xs text-[#59595B] dark:text-[#A0A0A8]">
                  <span>Subtotal</span>
                  <span className="font-bold text-[#141519] dark:text-white">{money(total)}</span>
                </div>
                <div className="flex justify-between text-xs text-[#59595B] dark:text-[#A0A0A8]">
                  <span>Shipping & Taxes</span>
                  <span>Calculated at checkout</span>
                </div>
                <div className="flex justify-between text-sm font-extrabold text-[#141519] dark:text-white pt-2 border-t border-[#E2E4E9] dark:border-[#23252B]">
                  <span>Estimated Total</span>
                  <span className="text-[#F47521]">{money(total)}</span>
                </div>
              </div>

              <div className="space-y-2 pt-2">
                <button
                  type="button"
                  onClick={handleCheckout}
                  className="w-full flex items-center justify-center gap-2 rounded bg-[#F47521] py-3 text-xs font-extrabold uppercase tracking-widest text-black hover:bg-[#FF8533] transition-colors"
                >
                  <span>Proceed to Checkout</span>
                  <ArrowRight size={14} />
                </button>

                <button
                  type="button"
                  onClick={handleViewBag}
                  className="w-full rounded border border-[#E2E4E9] bg-transparent py-3 text-xs font-bold uppercase tracking-widest text-[#141519] hover:border-[#F47521] hover:text-[#F47521] dark:border-[#2E313A] dark:text-white dark:hover:border-[#F47521] dark:hover:text-[#F47521] transition-colors"
                >
                  View Full Bag
                </button>
              </div>

              <p className="text-center text-[10px] font-semibold uppercase tracking-widest text-[#8A8A93]">
                100% Licensed Japanese Goods · Express Dispatch
              </p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
