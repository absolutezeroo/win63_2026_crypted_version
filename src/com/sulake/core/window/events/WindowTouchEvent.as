package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowTouchEvent extends _SafeCls_1884
   {
      
      public static const WINDOW_EVENT_TOUCH_BEGIN:String = "WTE_BEGIN";
      
      public static const _SafeStr_11246:String = "WTE_END";
      
      public static const WINDOW_EVENT_TOUCH_MOVE:String = "WTE_MOVE";
      
      public static const _SafeStr_10751:String = "WTE_OUT";
      
      public static const WINDOW_EVENT_TOUCH_OVER:String = "WTE_OVER";
      
      public static const _SafeStr_11670:String = "WTE_ROLL_OUT";
      
      public static const WINDOW_EVENT_TOUCH_ROLL_OVER:String = "WTE_ROLL_OVER";
      
      public static const _SafeStr_10679:String = "WTE_TAP";
      
      private static const _SafeStr_7347:Array = [];
      
      public var localX:Number;
      
      public var localY:Number;
      
      public var stageX:Number;
      
      public var stageY:Number;
      
      public var altKey:Boolean;
      
      public var ctrlKey:Boolean;
      
      public var shiftKey:Boolean;
      
      public var _SafeStr_10273:Number;
      
      public var sizeX:Number;
      
      public var sizeY:Number;
      
      public function WindowTouchEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_1728, param3:_SafeCls_1728, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number, param9:Number, param10:Number, param11:Boolean, param12:Boolean, param13:Boolean) : WindowTouchEvent
      {
         var _loc14_:WindowTouchEvent = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowTouchEvent();
         _loc14_._SafeStr_4778 = param1;
         _loc14_._window = param2;
         _loc14_._SafeStr_5891 = param3;
         _loc14_._SafeStr_4656 = false;
         _loc14_._SafeStr_6426 = _SafeStr_7347;
         _loc14_.sizeX = param6;
         _loc14_.sizeY = param7;
         _loc14_.localX = param4;
         _loc14_.localY = param5;
         _loc14_.stageX = param8;
         _loc14_.stageY = param9;
         _loc14_._SafeStr_10273 = param10;
         _loc14_.altKey = param11;
         _loc14_.ctrlKey = param12;
         _loc14_.shiftKey = param13;
         return _loc14_;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(_SafeStr_4778,window,related,localX,localY,sizeX,sizeY,stageX,stageY,_SafeStr_10273,altKey,ctrlKey,shiftKey);
      }
      
      override public function toString() : String
      {
         return "WindowTouchEvent { type: " + _SafeStr_4778 + " cancelable: " + _SafeStr_5651 + " window: " + _window + " localX: " + localX + " localY: " + localY + " }";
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
 * @identifier _SafeStr_10273 = "_-xr"
 * @identifier _SafeStr_10679 = "_-A1u"
 * @identifier _SafeStr_10751 = "_-JZ"
 * @identifier _SafeStr_11246 = "_-3R"
 * @identifier _SafeStr_11670 = "_-w1S"
 */
