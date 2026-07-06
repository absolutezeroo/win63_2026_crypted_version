package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowMessage extends _SafeCls_1884
   {
      
      private static const WINDOW_EVENT_MESSAGE:String = "WE_MESSAGE";
      
      private static const _SafeStr_7347:Array = [];
      
      public var message:String;
      
      public function WindowMessage()
      {
         super();
         _SafeStr_4778 = "WE_MESSAGE";
      }
      
      public static function allocate(param1:String, param2:_SafeCls_1728, param3:_SafeCls_1728, param4:Boolean = false) : _SafeCls_1884
      {
         var _loc5_:WindowMessage = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowMessage();
         _loc5_.message = param1;
         _loc5_._window = param2;
         _loc5_._SafeStr_5891 = param3;
         _loc5_._SafeStr_5651 = param4;
         _loc5_._SafeStr_4656 = false;
         _loc5_._SafeStr_6426 = _SafeStr_7347;
         return _loc5_;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(message,window,related,cancelable);
      }
      
      override public function toString() : String
      {
         return "WindowLinkEvent { type: " + _SafeStr_4778 + " message: " + message + " cancelable: " + _SafeStr_5651 + " window: " + _window + " }";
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
 * @identifier _SafeStr_5651 = "_-J1E"
 * @identifier _SafeStr_5891 = "_-U1i"
 * @identifier _SafeStr_6426 = "_-sq"
 * @identifier _SafeStr_7347 = "_-c1s"
 */
