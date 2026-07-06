package com.sulake.habbo.inventory.bots
{
   import _SafePkg_3095._SafeCls_3143;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BotGridItem
   {
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4556:_SafeCls_3143;
      
      private var _window:_SafeCls_1828;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _SafeStr_7496:Boolean;
      
      private var _SafeStr_4550:BotsView;
      
      private var _SafeStr_8091:int = -1;
      
      private var _SafeStr_6556:Boolean;
      
      private var _isUnseen:Boolean;
      
      public function BotGridItem(param1:BotsView, param2:_SafeCls_3143, param3:_SafeCls_63, param4:_SafeCls_76, param5:Boolean)
      {
         super();
         if(param1 == null || param2 == null || param3 == null || param4 == null)
         {
            return;
         }
         _assets = param4;
         _SafeStr_4550 = param1;
         _SafeStr_4556 = param2;
         _isUnseen = param5;
         var _loc7_:XmlAsset = param4.getAssetByName("inventory_thumb_xml") as XmlAsset;
         if(_loc7_ == null || _loc7_.content == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc7_.content as XML) as _SafeCls_1828;
         _window.procedure = eventHandler;
         var _loc6_:BitmapData = param1.getGridItemImage(param2);
         setImage(_loc6_);
         updateStatusGraphics();
      }
      
      public function dispose() : void
      {
         _assets = null;
         _SafeStr_4550 = null;
         _SafeStr_4556 = null;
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
               _SafeStr_4550.setSelectedGridItem(this);
               _SafeStr_6556 = true;
               break;
            case "WME_UP":
               _SafeStr_6556 = false;
               break;
            case "WME_OUT":
               if(_SafeStr_6556)
               {
                  _SafeStr_6556 = false;
                  _SafeStr_4550.placeItemToRoom(_SafeStr_4556.id,true);
               }
         }
      }
      
      public function setImage(param1:BitmapData) : void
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
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      public function get data() : _SafeCls_3143
      {
         return _SafeStr_4556;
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
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_6556 = "_-I2h"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_8091 = "_-PS"
 */
