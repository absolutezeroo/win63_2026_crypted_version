package com.sulake.core.window.utils
{
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class MouseEventQueue extends GenericEventQueue
   {
      
      protected var _SafeStr_7579:Point;
      
      public function MouseEventQueue(param1:IEventDispatcher)
      {
         super(param1);
         _SafeStr_7579 = new Point();
         _SafeStr_4887.addEventListener("click",mouseEventListener,false);
         _SafeStr_4887.addEventListener("doubleClick",mouseEventListener,false);
         _SafeStr_4887.addEventListener("mouseDown",mouseEventListener,false);
         _SafeStr_4887.addEventListener("mouseMove",mouseEventListener,false);
         _SafeStr_4887.addEventListener("mouseUp",mouseEventListener,false);
         _SafeStr_4887.addEventListener("mouseWheel",mouseEventListener,false);
         _SafeStr_4887.addEventListener("mouseWheelHorizontal",mouseEventListener,false);
      }
      
      public function get mousePosition() : Point
      {
         return _SafeStr_7579;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4887.removeEventListener("click",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("doubleClick",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("mouseDown",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("mouseMove",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("mouseUp",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("mouseWheel",mouseEventListener,false);
            _SafeStr_4887.removeEventListener("mouseWheelHorizontal",mouseEventListener,false);
            super.dispose();
         }
      }
      
      private function mouseEventListener(param1:MouseEvent) : void
      {
         var _loc2_:MouseEvent = null;
         _SafeStr_7579.x = param1.stageX;
         _SafeStr_7579.y = param1.stageY;
         if(param1.type == "mouseMove" && _eventArray.length > 0)
         {
            _loc2_ = _eventArray[_eventArray.length - 1] as MouseEvent;
            if(_loc2_ != null && _loc2_.type == "mouseMove")
            {
               _eventArray[_eventArray.length - 1] = param1;
               return;
            }
         }
         _eventArray.push(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4887 = "_-02C"
 * @identifier _SafeStr_7579 = "_-02N"
 */
