package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   
   public class HabbiconTileView implements _SafeCls_47
   {
      
      private static const _SafeStr_11060:uint = 12833703;
      
      private static const OWNED_BASE_HOVER:uint = 13492146;
      
      private static const OWNED_BASE_ACTIVE:uint = 13952185;
      
      private static const _SafeStr_11007:uint = 10076534;
      
      private static const OWNED_OUTLINE_HOVER:uint = 12376223;
      
      private static const OWNED_OUTLINE_ACTIVE:uint = 13887677;
      
      private static const NOT_OWNED_BASE_IDLE:uint = 14735042;
      
      private static const NOT_OWNED_BASE_HOVER:uint = 15261385;
      
      private static const NOT_OWNED_BASE_ACTIVE:uint = 15458251;
      
      private static const NOT_OWNED_OUTLINE_IDLE:uint = 13944493;
      
      private static const NOT_OWNED_OUTLINE_HOVER:uint = 15129800;
      
      private static const NOT_OWNED_OUTLINE_ACTIVE:uint = 15392717;
      
      public static const _SafeStr_8264:Vector.<HabbiconTileView> = new Vector.<HabbiconTileView>(0);
      
      private static const _SafeStr_9646:ColorTransform = new ColorTransform(0.35,0.35,0.35,0.65,90,85,80,0);
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _SafeStr_4718:HabbiconEntryModel;
      
      private var _SafeStr_6330:Function;
      
      private var _SafeStr_5943:Boolean;
      
      private var _active:Boolean;
      
      private var _disposed:Boolean;
      
      public function HabbiconTileView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _window.addEventListener("WME_CLICK",onClicked);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
      }
      
      public static function claim(param1:_SafeCls_1828) : HabbiconTileView
      {
         var _loc2_:HabbiconTileView = null;
         if(_SafeStr_8264.length > 0)
         {
            _loc2_ = _SafeStr_8264.pop();
         }
         else
         {
            _loc2_ = new HabbiconTileView(param1);
         }
         return _loc2_;
      }
      
      public static function release(param1:HabbiconTileView) : void
      {
         param1.recycle();
         _SafeStr_8264.push(param1);
      }
      
      public function initialize(param1:HabbiconController, param2:HabbiconEntryModel, param3:Function) : void
      {
         _SafeStr_4593 = param1;
         _SafeStr_6330 = param3;
         _window.visible = true;
         refresh(param2);
      }
      
      public function recycle() : void
      {
         if(_window.parent != null)
         {
            (_window.parent as _SafeCls_1828).removeChild(_window);
         }
         clearBitmap();
         _SafeStr_4593 = null;
         _SafeStr_4718 = null;
         _SafeStr_6330 = null;
         _SafeStr_5943 = false;
         _active = false;
         _window.visible = false;
         favoriteIcon.visible = false;
         claimableIcon.visible = false;
         lockedOverlay.visible = false;
         updateLook();
      }
      
      public function refresh(param1:HabbiconEntryModel) : void
      {
         _SafeStr_4718 = param1;
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1.habbiconId,false);
         var _loc3_:BitmapData = _loc2_ != null ? _loc2_.clone() : new BitmapData(40,40,true,0);
         clearBitmap();
         if(!param1.owned && !param1.claimable)
         {
            _loc3_.colorTransform(_loc3_.rect,_SafeStr_9646);
         }
         bitmap.bitmap = _loc3_;
         bitmap.invalidate();
         favoriteIcon.visible = param1.owned && param1.favorite;
         claimableIcon.visible = param1.claimable && !param1.owned;
         lockedOverlay.visible = !param1.owned && !param1.claimable;
         updateLook();
      }
      
      public function setActive(param1:Boolean) : void
      {
         _active = param1;
         updateLook();
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get item() : HabbiconEntryModel
      {
         return _SafeStr_4718;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window.parent != null)
         {
            (_window.parent as _SafeCls_1828).removeChild(_window);
         }
         _window.removeEventListener("WME_CLICK",onClicked);
         _window.removeEventListener("WME_OVER",onOver);
         _window.removeEventListener("WME_OUT",onOut);
         clearBitmap();
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4718 = null;
         _SafeStr_6330 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function clearBitmap() : void
      {
         if(bitmap.bitmap != null)
         {
            bitmap.bitmap.dispose();
            bitmap.bitmap = null;
         }
      }
      
      private function updateLook() : void
      {
         var _loc4_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 12833703 : 14735042;
         var _loc6_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 13492146 : 15261385;
         var _loc5_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 13952185 : 15458251;
         var _loc3_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 10076534 : 13944493;
         var _loc2_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 12376223 : 15129800;
         var _loc1_:uint = _SafeStr_4718 != null && _SafeStr_4718.owned ? 13887677 : 15392717;
         tileBackground.color = 0xFF000000 | (_active ? _loc5_ : (_SafeStr_5943 ? _loc6_ : _loc4_));
         tileBorder.color = 0xFF000000 | (_active ? _loc1_ : (_SafeStr_5943 ? _loc2_ : _loc3_));
      }
      
      private function onClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6330 != null)
         {
            _SafeStr_6330(this);
         }
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateLook();
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateLook();
      }
      
      private function get bitmap() : _SafeCls_2133
      {
         return _window.findChildByName("bitmap") as _SafeCls_2133;
      }
      
      private function get favoriteIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("favorite_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get claimableIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("claimable_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get lockedOverlay() : _SafeCls_1728
      {
         return _window.findChildByName("locked_overlay");
      }
      
      private function get tileBackground() : _SafeCls_1728
      {
         return _window.findChildByName("tile_background");
      }
      
      private function get tileBorder() : _SafeCls_2254
      {
         return _window.findChildByName("tile_border") as _SafeCls_2254;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6330 = "_-cC"
 * @identifier _SafeStr_8264 = "_-n1h"
 * @identifier _SafeStr_9646 = "_-L2M"
 * @identifier _SafeStr_11007 = "_-C1y"
 * @identifier _SafeStr_11060 = "_-513"
 */
