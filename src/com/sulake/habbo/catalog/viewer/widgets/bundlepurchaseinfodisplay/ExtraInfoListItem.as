package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   
   public class ExtraInfoListItem implements _SafeCls_47
   {
      
      public static const ALIGN_TOP:int = 0;
      
      public static const ALIGN_BOTTOM:int = 1;
      
      public static const ALIGN_OVERLAY:int = 2;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4556:ExtraInfoItemData;
      
      private var _SafeStr_8317:int;
      
      private var _SafeStr_10006:Boolean;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9164:Number;
      
      private var _SafeStr_9344:Number;
      
      private var _SafeStr_9605:Boolean = false;
      
      public function ExtraInfoListItem(param1:BundlePurchaseExtraInfoWidget, param2:int, param3:ExtraInfoItemData, param4:int = 0, param5:Boolean = false)
      {
         super();
         _SafeStr_4872 = param2;
         _SafeStr_4556 = param3;
         _SafeStr_8317 = param4;
         _SafeStr_10006 = param5;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
         _disposed = true;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function get data() : ExtraInfoItemData
      {
         return _SafeStr_4556;
      }
      
      public function set data(param1:ExtraInfoItemData) : void
      {
         _SafeStr_4556 = param1;
      }
      
      public function get alignment() : int
      {
         return _SafeStr_8317;
      }
      
      public function get alwaysOnTop() : Boolean
      {
         return _SafeStr_10006;
      }
      
      public function get creationSeconds() : Number
      {
         return _SafeStr_9164;
      }
      
      public function set creationSeconds(param1:Number) : void
      {
         _SafeStr_9164 = param1;
      }
      
      public function get isItemRemoved() : Boolean
      {
         return _SafeStr_9605;
      }
      
      public function get removalSeconds() : Number
      {
         return _SafeStr_9344;
      }
      
      public function set removalSeconds(param1:Number) : void
      {
         _SafeStr_9344 = param1;
         _SafeStr_9605 = true;
      }
      
      public function getRenderedWindow() : _SafeCls_1828
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8317 = "_-o1l"
 * @identifier _SafeStr_9164 = "_-66"
 * @identifier _SafeStr_9344 = "_-n1f"
 * @identifier _SafeStr_9605 = "_-LS"
 * @identifier _SafeStr_10006 = "_-I1g"
 */
