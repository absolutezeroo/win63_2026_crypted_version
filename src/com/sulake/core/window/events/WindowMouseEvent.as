package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class WindowMouseEvent extends _SafeCls_1884
   {
      
      public static const CLICK:String = "WME_CLICK";
      
      public static const DOUBLE_CLICK:String = "WME_DOUBLE_CLICK";
      
      public static const DOWN:String = "WME_DOWN";
      
      public static const MIDDLE_CLICK:String = "WME_MIDDLE_CLICK";
      
      public static const _SafeStr_10482:String = "WME_MIDDLE_DOWN";
      
      public static const _SafeStr_11114:String = "WME_MIDDLE_UP";
      
      public static const MOVE:String = "WME_MOVE";
      
      public static const _SafeStr_10971:String = "WME_OUT";
      
      public static const OVER:String = "WME_OVER";
      
      public static const _SafeStr_10286:String = "WME_UP";
      
      public static const UP_OUTSIDE:String = "WME_UP_OUTSIDE";
      
      public static const _SafeStr_11283:String = "WME_WHEEL";
      
      public static const WHEEL_HORIZONTAL:String = "WME_WHEEL_HORIZONTAL";
      
      public static const RIGHT_CLICK:String = "WME_RIGHT_CLICK";
      
      public static const _SafeStr_11105:String = "WME_RIGHT_DOWN";
      
      public static const _SafeStr_10650:String = "WME_RIGHT_UP";
      
      public static const ROLL_OUT:String = "WME_ROLL_OUT";
      
      public static const ROLL_OVER:String = "WME_ROLL_OVER";
      
      public static const HOVERING:String = "WME_HOVERING";
      
      public static const CLICK_AWAY:String = "WME_CLICK_AWAY";
      
      private static const _SafeStr_7347:Array = [];
      
      public var delta:int;
      
      public var localX:Number;
      
      public var localY:Number;
      
      public var stageX:Number;
      
      public var stageY:Number;
      
      public var altKey:Boolean;
      
      public var ctrlKey:Boolean;
      
      public var shiftKey:Boolean;
      
      public var buttonDown:Boolean;
      
      public function WindowMouseEvent()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_1728, param3:_SafeCls_1728, param4:Number, param5:Number, param6:Number, param7:Number, param8:Boolean, param9:Boolean, param10:Boolean, param11:Boolean, param12:int) : WindowMouseEvent
      {
         var _loc13_:WindowMouseEvent = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new WindowMouseEvent();
         _loc13_._SafeStr_4778 = param1;
         _loc13_._window = param2;
         _loc13_._SafeStr_5891 = param3;
         _loc13_._SafeStr_4656 = false;
         _loc13_._SafeStr_5651 = true;
         _loc13_._SafeStr_6426 = _SafeStr_7347;
         _loc13_.localX = param4;
         _loc13_.localY = param5;
         _loc13_.stageX = param6;
         _loc13_.stageY = param7;
         _loc13_.altKey = param8;
         _loc13_.ctrlKey = param9;
         _loc13_.shiftKey = param10;
         _loc13_.buttonDown = param11;
         _loc13_.delta = param12;
         return _loc13_;
      }
      
      override public function clone() : _SafeCls_1884
      {
         return allocate(_SafeStr_4778,window,related,localX,localY,stageX,stageY,altKey,ctrlKey,shiftKey,buttonDown,delta);
      }
      
      override public function toString() : String
      {
         return "WindowMouseEvent { type: " + _SafeStr_4778 + " cancelable: " + _SafeStr_5651 + " window: " + _window + " localX: " + localX + " localY: " + localY + " }";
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
 * @identifier _SafeStr_10286 = "_-c1X"
 * @identifier _SafeStr_10482 = "_-lA"
 * @identifier _SafeStr_10650 = "_-S1L"
 * @identifier _SafeStr_10971 = "_-Bn"
 * @identifier _SafeStr_11105 = "_-i1W"
 * @identifier _SafeStr_11114 = "_-22o"
 * @identifier _SafeStr_11283 = "_-k1h"
 */
