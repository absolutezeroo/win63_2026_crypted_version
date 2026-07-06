package com.sulake.habbo.quest.seasonalcalendar
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CalendarArrowButton
   {
      
      public static const DIRECTION_BACK:int = 0;
      
      public static const _SafeStr_11418:int = 1;
      
      public static const STATE_INACTIVE:int = 0;
      
      public static const STATE_ACTIVE:int = 1;
      
      public static const STATE_HILITE:int = 2;
      
      private static const PRESSED_OFFSET_PIXELS:Point = new Point(1,1);
      
      private var _window:_SafeCls_2133;
      
      private var _callback:Function;
      
      private var _SafeStr_4597:int = 0;
      
      private var _pressed:Boolean = false;
      
      private var _SafeStr_7537:Point;
      
      private var _SafeStr_6755:BitmapData;
      
      private var _SafeStr_6794:BitmapData;
      
      private var _SafeStr_6867:BitmapData;
      
      public function CalendarArrowButton(param1:_SafeCls_76, param2:_SafeCls_2133, param3:int, param4:Function)
      {
         super();
         _window = param2;
         _window.procedure = procedure;
         _callback = param4;
         switch(param3)
         {
            case 0:
               _SafeStr_6794 = BitmapData(param1.getAssetByName("arrow_back_active").content).clone();
               _SafeStr_6755 = BitmapData(param1.getAssetByName("arrow_back_inactive").content).clone();
               _SafeStr_6867 = BitmapData(param1.getAssetByName("arrow_back_hilite").content).clone();
               break;
            case 1:
               _SafeStr_6794 = BitmapData(param1.getAssetByName("arrow_next_active").content).clone();
               _SafeStr_6755 = BitmapData(param1.getAssetByName("arrow_next_inactive").content).clone();
               _SafeStr_6867 = BitmapData(param1.getAssetByName("arrow_next_hilite").content).clone();
         }
         _SafeStr_7537 = new Point(_window.x,_window.y);
         updateWindow();
      }
      
      public function dispose() : void
      {
         _SafeStr_6794 = null;
         _SafeStr_6867 = null;
         _SafeStr_6755 = null;
         _window.procedure = null;
         _window = null;
         _callback = null;
      }
      
      public function activate() : void
      {
         if(_SafeStr_4597 != 1 && _SafeStr_4597 != 2)
         {
            _SafeStr_4597 = 1;
         }
         updateWindow();
      }
      
      public function deactivate() : void
      {
         _SafeStr_4597 = 0;
         updateWindow();
      }
      
      public function isInactive() : Boolean
      {
         return _SafeStr_4597 == 0;
      }
      
      private function updateWindow() : void
      {
         switch(_SafeStr_4597)
         {
            case 0:
               _window.bitmap = _SafeStr_6755;
               break;
            case 1:
               _window.bitmap = _SafeStr_6794;
               break;
            case 2:
               _window.bitmap = _SafeStr_6867;
         }
         if(_pressed)
         {
            _window.x = _SafeStr_7537.x + PRESSED_OFFSET_PIXELS.x;
            _window.y = _SafeStr_7537.y + PRESSED_OFFSET_PIXELS.y;
         }
         else
         {
            _window.position = _SafeStr_7537;
         }
      }
      
      private function procedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1 as WindowMouseEvent != null)
         {
            switch(param1.type)
            {
               case "WME_OVER":
                  if(_SafeStr_4597 != 0)
                  {
                     _SafeStr_4597 = 2;
                  }
                  break;
               case "WME_OUT":
                  if(_SafeStr_4597 != 0)
                  {
                     _SafeStr_4597 = 1;
                  }
                  break;
               case "WME_DOWN":
                  _pressed = true;
                  break;
               case "WME_UP":
               case "WME_UP_OUTSIDE":
                  _pressed = false;
            }
            updateWindow();
            _callback(param1,param2);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_6755 = "_-11T"
 * @identifier _SafeStr_6794 = "_-m9"
 * @identifier _SafeStr_6867 = "_-Xj"
 * @identifier _SafeStr_7537 = "_-u1t"
 * @identifier _SafeStr_11418 = "_-X21"
 */
