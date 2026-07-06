package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2538.WiredRoomStatsData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4013 implements IMessageParser
   {
      
      private var _SafeStr_4629:WiredRoomStatsData;
      
      public function _SafeCls_4013()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4629 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4629 = new WiredRoomStatsData(param1);
         return true;
      }
      
      public function get roomStats() : WiredRoomStatsData
      {
         return _SafeStr_4629;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4013 = "_-C1P"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4629 = "_-T2k"
 */
