package com.sulake.habbo.catalog.special_items_display.view
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.catalog.special_items_display.SpecialItemsView;
   import com.sulake.habbo.catalog.special_items_display.model._SafeCls_2380;
   import com.sulake.habbo.window.widgets._SafeCls_2029;
   
   public class SpecialItemElementView implements _SafeCls_47
   {
      
      private static const BLEND_BUFFERING:Number = 0.05;
      
      private var _SafeStr_4550:SpecialItemsView;
      
      private var _window:_SafeCls_2270;
      
      private var _SafeStr_4718:_SafeCls_2380;
      
      private var _SafeStr_7902:Number;
      
      private var _point:Object;
      
      private var _disposed:* = false;
      
      public function SpecialItemElementView(param1:SpecialItemsView, param2:_SafeCls_2380)
      {
         super();
         _SafeStr_4718 = param2;
         _SafeStr_4550 = param1;
         _window = param1.productDisplayTemplate.clone() as _SafeCls_2270;
         var _loc3_:_SafeCls_2029 = _window.widget as _SafeCls_2029;
         _loc3_.productInfo = param2;
         _loc3_.pivot = 7;
      }
      
      public function updateRotation(param1:Number) : void
      {
         updatePointAndFocus(param1);
         var _loc5_:int = _point.x * 216 - 80 + 42;
         var _loc4_:int = _point.y * 73 - 113;
         _window.x = _loc5_;
         _window.y = _loc4_;
         var _loc2_:_SafeCls_2029 = _window.widget as _SafeCls_2029;
         var _loc3_:Number = Number(_point.y);
         if(_SafeStr_4550.totalElements <= 4)
         {
            _loc3_ = Math.max(0.25,_loc3_);
         }
         else if(_loc3_ < 0.05)
         {
            _loc3_ = 0;
         }
         _loc3_ = Math.min(_loc3_,1);
         var _loc6_:Boolean = Math.abs(_loc2_.blend - _loc3_) > 0.05 || _loc3_ == 0 && _loc2_.blend != 0 || _loc3_ == 1 && _loc2_.blend != 1;
         if(_loc6_)
         {
            _loc2_.blend = _loc3_;
         }
      }
      
      private function updatePointAndFocus(param1:Number) : void
      {
         var _loc4_:Number = _SafeStr_4718.index - param1;
         var _loc7_:Number = _loc4_ + _SafeStr_4550.totalElements;
         var _loc2_:Number = _loc4_ - _SafeStr_4550.totalElements;
         if(Math.abs(_loc7_) < Math.abs(_loc4_))
         {
            _loc4_ = _loc7_;
         }
         else if(Math.abs(_loc2_) < Math.abs(_loc4_))
         {
            _loc4_ = _loc2_;
         }
         _SafeStr_7902 = 0;
         if(Math.abs(_loc4_) < 0.5)
         {
            _SafeStr_7902 = 1 - Math.abs(_loc4_) * 2;
         }
         var _loc8_:Number = 180 + 90 * _loc4_;
         _loc8_ = Math.min(Math.max(_loc8_,0),360);
         var _loc6_:Number = _loc8_ * 3.141592653589793 / 180;
         var _loc3_:Number = 0.5 - 0.5 * Math.sin(_loc6_);
         var _loc5_:Number = 0.5 - 0.5 * Math.cos(_loc6_);
         _point = {
            "x":_loc3_,
            "y":_loc5_
         };
      }
      
      public function get focusValue() : Number
      {
         return _SafeStr_7902;
      }
      
      public function get item() : _SafeCls_2380
      {
         return _SafeStr_4718;
      }
      
      public function get window() : _SafeCls_2270
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_4550 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2029 = "_-US"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2380 = "_-F1X"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_7902 = "_-FR"
 */
