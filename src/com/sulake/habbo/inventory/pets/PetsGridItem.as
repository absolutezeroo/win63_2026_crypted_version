package com.sulake.habbo.inventory.pets
{
   import _SafePkg_2554._SafeCls_2577;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PetsGridItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4853:_SafeCls_2577;
      
      private var _window:_SafeCls_1828;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _SafeStr_7496:Boolean;
      
      private var _SafeStr_7332:PetsView;
      
      private var _SafeStr_8091:int = -1;
      
      private var _SafeStr_6556:Boolean;
      
      private var _isUnseen:Boolean;
      
      public function PetsGridItem(param1:PetsView, param2:_SafeCls_2577, param3:_SafeCls_63, param4:_SafeCls_76, param5:Boolean)
      {
         super();
         if(param1 == null || param2 == null || param3 == null || param4 == null)
         {
            return;
         }
         _assets = param4;
         _SafeStr_7332 = param1;
         _SafeStr_4853 = param2;
         _isUnseen = param5;
         var _loc8_:XmlAsset = param4.getAssetByName("inventory_thumb_xml") as XmlAsset;
         if(_loc8_ == null || _loc8_.content == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc8_.content as XML) as _SafeCls_1828;
         _window.procedure = eventHandler;
         var _loc7_:int = 64;
         var _loc11_:int = 3;
         var _loc9_:Boolean = false;
         var _loc6_:String = null;
         if(param2.typeId == 15)
         {
            _loc7_ = 32;
            _loc11_ = 2;
            _loc9_ = true;
         }
         else if(param2.typeId == 35)
         {
            _loc7_ = 64;
            _loc11_ = 3;
            _loc9_ = true;
         }
         else if(param2.typeId == 26 || param2.typeId == 27)
         {
            _loc7_ = 32;
            _loc11_ = 3;
            _loc9_ = true;
         }
         else if(param2.typeId == 16)
         {
            _loc7_ = 32;
            _loc11_ = 2;
            _loc9_ = true;
            if(param2.level >= 7)
            {
               _loc6_ = "std";
            }
            else
            {
               _loc6_ = "grw" + param2.level;
            }
         }
         var _loc10_:BitmapData = param1.getPetImage(param2,_loc11_,_loc9_,this,_loc7_,_loc6_);
         setPetImage(_loc10_);
         updateRarityOverlay();
         updateStatusGraphics();
      }
      
      public function dispose() : void
      {
         _assets = null;
         _SafeStr_7332 = null;
         _SafeStr_4853 = null;
         _SafeStr_5584 = null;
         _SafeStr_8091 = -1;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function eventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         switch(param1.type)
         {
            case "WME_DOWN":
               _SafeStr_7332.setSelectedGridItem(this);
               _SafeStr_6556 = true;
               break;
            case "WME_UP":
               _SafeStr_6556 = false;
               break;
            case "WME_OUT":
               if(_SafeStr_6556)
               {
                  _SafeStr_6556 = false;
                  _SafeStr_7332.placePetToRoom(_SafeStr_4853.id,true);
               }
         }
      }
      
      public function setPetImage(param1:BitmapData) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_2133 = _window.findChildByName("bitmap") as _SafeCls_2133;
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height);
         _loc2_.fillRect(_loc2_.rect,0);
         _loc2_.copyPixels(param1,param1.rect,new Point(_loc2_.width / 2 - param1.width / 2,_loc2_.height / 2 - param1.height / 2));
         if(_loc3_.bitmap)
         {
            _loc3_.bitmap.dispose();
         }
         _loc3_.bitmap = _loc2_;
      }
      
      public function setUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            updateStatusGraphics();
         }
      }
      
      public function setSelected(param1:Boolean) : void
      {
         if(_SafeStr_7496 != param1)
         {
            _SafeStr_7496 = param1;
            if(!_window || !_SafeStr_5584)
            {
               return;
            }
            updateStatusGraphics();
         }
      }
      
      private function updateStatusGraphics() : void
      {
         var _loc1_:_SafeCls_1728 = _window.findChildByName("outline");
         if(_loc1_ != null)
         {
            _loc1_.visible = _SafeStr_7496;
         }
         if(!_SafeStr_5584)
         {
            _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         }
         _SafeStr_5584.color = _isUnseen ? 10275685 : 13421772;
      }
      
      private function updateRarityOverlay() : void
      {
         var _loc1_:IRarityItemGridOverlayWidget = null;
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2270 = _window.findChildByName("rarity_item_overlay_container") as _SafeCls_2270;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_4853 != null && _SafeStr_4853.rarityLevel >= 0)
         {
            _loc1_ = IRarityItemGridOverlayWidget(_loc2_.widget);
            _loc1_.rarityLevel = _SafeStr_4853.rarityLevel;
            _loc2_.visible = true;
         }
         else
         {
            _loc2_.visible = false;
         }
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      public function get pet() : _SafeCls_2577
      {
         return _SafeStr_4853;
      }
      
      public function set imageDownloadId(param1:int) : void
      {
         _SafeStr_8091 = param1;
      }
      
      public function get imageDownloadId() : int
      {
         return _SafeStr_8091;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_6556 = "_-I2h"
 * @identifier _SafeStr_7332 = "_-V2y"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_8091 = "_-PS"
 */
