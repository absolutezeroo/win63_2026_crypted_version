package com.sulake.habbo.freeflowchat.viewer.simulation
{
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.geom.Rectangle;
   
   public class ChatBubbleSimulationWithLimitedWideRect extends ChatBubbleSimulationEntity
   {
      
      public static const WIDERECT_WIDTH:int = 240;
      
      private var _SafeStr_6370:Number;
      
      public function ChatBubbleSimulationWithLimitedWideRect(param1:PooledChatBubble)
      {
         super(param1,false);
         _SafeStr_4610 = new Rectangle();
         _SafeStr_4610.width = 240;
         _SafeStr_4610.height = _SafeStr_4592.height / 2;
         _SafeStr_6370 = -(240 - _SafeStr_4592.width) / 2;
         _SafeStr_4610.x = _SafeStr_4592.x + _SafeStr_6370;
         _SafeStr_4610.y = _SafeStr_4592.y;
      }
      
      override public function set x(param1:Number) : void
      {
         _SafeStr_4555 += (param1 - _SafeStr_4555) * (1 - 0.1);
         _SafeStr_4592.x = _SafeStr_4555;
         if(_SafeStr_4610)
         {
            _SafeStr_4610.x = _SafeStr_4592.x + _SafeStr_6370;
         }
      }
      
      override public function initializePosition(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = _visualization.overlap;
         _SafeStr_4555 = param1 + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_4557 = param2 + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_4592.x = _SafeStr_4555;
         _SafeStr_4592.y = _SafeStr_4557;
         if(_SafeStr_4610)
         {
            _SafeStr_4610.x = _SafeStr_4592.x + _SafeStr_6370;
            _SafeStr_4610.y = _SafeStr_4592.y;
         }
      }
      
      public function get wideRectOffset() : Number
      {
         return _SafeStr_6370;
      }
      
      public function set wideRectOffset(param1:Number) : void
      {
         _SafeStr_6370 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4592 = "_-lX"
 * @identifier _SafeStr_4610 = "_-Kr"
 * @identifier _SafeStr_6370 = "_-N16"
 */
