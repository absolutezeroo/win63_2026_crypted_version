package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowDisposeEvent extends _SafeCls_1884
   {
      
      public static const _SafeStr_11348:String = "WINDOW_DISPOSE_EVENT";
      
      private static const _SafeStr_7347:Array = [];
      
      public function WindowDisposeEvent()
      {
         super();
         _SafeStr_4778 = "WINDOW_DISPOSE_EVENT";
      }
      
      public static function allocate(param1:_SafeCls_1728) : WindowDisposeEvent
      {
         var _loc2_:WindowDisposeEvent = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowDisposeEvent();
         _loc2_._window = param1;
         _loc2_._SafeStr_4656 = false;
         _loc2_._SafeStr_6426 = _SafeStr_7347;
         return _loc2_;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(window);
      }
      
      override public function toString() : String
      {
         return "WindowDisposeEvent { type: " + _SafeStr_4778 + " window: " + _window + " }";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6426 = "_-sq"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_11348 = "_-Ol"
 */
