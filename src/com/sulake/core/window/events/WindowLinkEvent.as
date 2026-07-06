package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowLinkEvent extends _SafeCls_1884
   {
      
      public static const _SafeStr_10633:String = "WE_LINK";
      
      private static const _SafeStr_7347:Array = [];
      
      private var _SafeStr_5371:String;
      
      public function WindowLinkEvent()
      {
         super();
         _SafeStr_4778 = "WE_LINK";
      }
      
      public static function allocate(param1:String, param2:_SafeCls_1728, param3:_SafeCls_1728) : _SafeCls_1884
      {
         var _loc4_:WindowLinkEvent = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowLinkEvent();
         _loc4_._SafeStr_5371 = param1;
         _loc4_._window = param2;
         _loc4_._SafeStr_5891 = param3;
         _loc4_._SafeStr_4656 = false;
         _loc4_._SafeStr_6426 = _SafeStr_7347;
         return _loc4_;
      }
      
      public function get link() : String
      {
         return _SafeStr_5371;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(_SafeStr_5371,window,related);
      }
      
      override public function toString() : String
      {
         return "WindowLinkEvent { type: " + _SafeStr_4778 + " link: " + link + " cancelable: " + _SafeStr_5651 + " window: " + _window + " }";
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
 * @identifier _SafeStr_5371 = "_-y1z"
 * @identifier _SafeStr_5651 = "_-J1E"
 * @identifier _SafeStr_5891 = "_-U1i"
 * @identifier _SafeStr_6426 = "_-sq"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_10633 = "_-32W"
 */
