package com.sulake.room.messages
{
   import com.sulake.room.utils.IVector3d;
   
   public class RoomObjectUpdateMessage
   {
      
      protected var _SafeStr_4725:IVector3d;
      
      protected var _SafeStr_5422:IVector3d;
      
      public function RoomObjectUpdateMessage(param1:IVector3d, param2:IVector3d)
      {
         super();
         _SafeStr_4725 = param1;
         _SafeStr_5422 = param2;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_4725;
      }
      
      public function get dir() : IVector3d
      {
         return _SafeStr_5422;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_5422 = "_-Y1J"
 */
