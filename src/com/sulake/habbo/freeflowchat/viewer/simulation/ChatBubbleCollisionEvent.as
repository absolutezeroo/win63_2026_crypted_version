package com.sulake.habbo.freeflowchat.viewer.simulation
{
   public class ChatBubbleCollisionEvent
   {
      
      private var _SafeStr_5152:ChatBubbleSimulationEntity;
      
      private var _SafeStr_5170:ChatBubbleSimulationEntity;
      
      public function ChatBubbleCollisionEvent(param1:ChatBubbleSimulationEntity, param2:ChatBubbleSimulationEntity)
      {
         super();
         _SafeStr_5152 = param1;
         _SafeStr_5170 = param2;
      }
      
      public function get first() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152;
      }
      
      public function get second() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5170;
      }
      
      public function get top() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152.y < _SafeStr_5170.y ? _SafeStr_5152 : _SafeStr_5170;
      }
      
      public function get bottom() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152.y >= _SafeStr_5170.y ? _SafeStr_5152 : _SafeStr_5170;
      }
      
      public function get left() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152.x < _SafeStr_5170.x ? _SafeStr_5152 : _SafeStr_5170;
      }
      
      public function get right() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152.x >= _SafeStr_5170.x ? _SafeStr_5152 : _SafeStr_5170;
      }
      
      public function get areSameY() : Boolean
      {
         return int(_SafeStr_5152.y) == int(_SafeStr_5170.y);
      }
      
      public function get older() : ChatBubbleSimulationEntity
      {
         return _SafeStr_5152.timeStamp < _SafeStr_5170.timeStamp ? _SafeStr_5152 : _SafeStr_5170;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5152 = "_-d16"
 * @identifier _SafeStr_5170 = "_-K1"
 */
