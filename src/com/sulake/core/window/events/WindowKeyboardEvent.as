package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class WindowKeyboardEvent extends _SafeCls_1884
   {
      
      public static const _SafeStr_11223:String = "WKE_KEY_UP";
      
      public static const _SafeStr_11389:String = "WKE_KEY_DOWN";
      
      private static const _SafeStr_7347:Array = [];
      
      private var _SafeStr_6262:KeyboardEvent;
      
      public function WindowKeyboardEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:Event, param3:_SafeCls_1728, param4:_SafeCls_1728, param5:Boolean = false) : WindowKeyboardEvent
      {
         var _loc6_:WindowKeyboardEvent = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowKeyboardEvent();
         _loc6_._SafeStr_4778 = param1;
         _loc6_._SafeStr_6262 = param2 as KeyboardEvent;
         _loc6_._window = param3;
         _loc6_._SafeStr_5891 = param4;
         _loc6_._SafeStr_4656 = false;
         _loc6_._SafeStr_5651 = param5;
         _loc6_._SafeStr_6426 = _SafeStr_7347;
         return _loc6_;
      }
      
      public function get charCode() : uint
      {
         return _SafeStr_6262.charCode;
      }
      
      public function get keyCode() : uint
      {
         return _SafeStr_6262.keyCode;
      }
      
      public function get keyLocation() : uint
      {
         return _SafeStr_6262.keyLocation;
      }
      
      public function get altKey() : Boolean
      {
         return _SafeStr_6262.altKey;
      }
      
      public function get shiftKey() : Boolean
      {
         return _SafeStr_6262.shiftKey;
      }
      
      public function get ctrlKey() : Boolean
      {
         return _SafeStr_6262.ctrlKey;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(_SafeStr_4778,_SafeStr_6262,window,related,cancelable);
      }
      
      override public function toString() : String
      {
         return "WindowKeyboardEvent { type: " + _SafeStr_4778 + " cancelable: " + _SafeStr_5651 + " window: " + _window + " charCode: " + charCode + " }";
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
 * @identifier _SafeStr_6262 = "_-Z1m"
 * @identifier _SafeStr_6426 = "_-sq"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_11223 = "_-GK"
 * @identifier _SafeStr_11389 = "_-B1k"
 */
