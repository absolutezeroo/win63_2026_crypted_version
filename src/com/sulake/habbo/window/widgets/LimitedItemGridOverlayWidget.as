package com.sulake.habbo.window.widgets
{
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_4213;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class LimitedItemGridOverlayWidget implements ILimitedItemGridOverlayWidget, _SafeCls_64
   {
      
      public static const TYPE:String = "limited_item_overlay_grid";
      
      private const SHINE_INTERVAL_MS:uint = 10000;
      
      private const SHINE_LENGTH_MS:uint = 250;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_7218:BitmapData;
      
      private var _SafeStr_5694:_SafeCls_2133;
      
      private var _serialNumber:int;
      
      private var _SafeStr_6057:uint = getTimer();
      
      private var _SafeStr_7381:uint = _SafeStr_6057;
      
      private var _SafeStr_7532:Boolean = false;
      
      public function LimitedItemGridOverlayWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_7218 = BitmapData(_windowManager.assets.getAssetByName("unique_item_label_plaque_metal").content).clone();
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("unique_item_overlay_griditem_xml").content)));
         _SafeStr_5694 = _SafeCls_2133(_SafeStr_4667.findChildByName("unique_item_overlay_plaque_background_bitmap"));
         _SafeStr_5694.bitmap = _SafeStr_7218;
         _SafeStr_4738.rootWindow = _SafeStr_4667;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7532)
            {
               _windowManager.removeUpdateReceiver(this);
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set serialNumber(param1:int) : void
      {
         _serialNumber = param1;
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(_SafeStr_4667.findChildByName("unique_item_overlay_plaque_number_bitmap"));
         _loc2_.bitmap = _SafeCls_4213.createBitmap(_windowManager.assets,serialNumber,_loc2_.width,_loc2_.height);
      }
      
      public function set seriesSize(param1:int) : void
      {
      }
      
      public function get serialNumber() : int
      {
         return _serialNumber;
      }
      
      public function get seriesSize() : int
      {
         return 0;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get animated() : Boolean
      {
         return _SafeStr_7532;
      }
      
      public function set animated(param1:Boolean) : void
      {
         _SafeStr_7532 = param1;
         if(_SafeStr_7532)
         {
            _windowManager.registerUpdateReceiver(this,5);
         }
         else
         {
            _windowManager.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         if(!disposed)
         {
            _SafeStr_6057 += param1;
            if(_SafeStr_6057 - _SafeStr_7381 > 10000)
            {
               _loc2_ = new BitmapData(_SafeStr_5694.width,_SafeStr_5694.height,false);
               _loc3_ = (_SafeStr_6057 - _SafeStr_7381 - 10000) / 250;
               if(_loc3_ < 1)
               {
                  _loc4_ = (_SafeStr_7218.height - _SafeStr_5694.height) * _loc3_;
                  _loc2_.copyPixels(_SafeStr_7218,new Rectangle(0,_loc4_,_SafeStr_5694.width,_SafeStr_5694.height),new Point(0,0));
                  _SafeStr_5694.bitmap = _loc2_;
               }
               else
               {
                  _SafeStr_5694.bitmap = _SafeStr_7218;
                  _SafeStr_7381 = _SafeStr_6057;
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_4213 = "_-oU"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_5694 = "_-E1s"
 * @identifier _SafeStr_6057 = "_-fX"
 * @identifier _SafeStr_7218 = "_-O2h"
 * @identifier _SafeStr_7381 = "_-Y2L"
 * @identifier _SafeStr_7532 = "_-929"
 */
