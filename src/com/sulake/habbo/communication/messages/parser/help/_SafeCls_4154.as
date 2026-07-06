package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4154 implements IMessageParser
   {
      
      private var _SafeStr_6722:int = 0;
      
      private var _roomName:String = "";
      
      public function _SafeCls_4154()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         return true;
      }
      
      public function getRoomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function getRoomName() : String
      {
         return _roomName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4154 = "_-i1D"
 * @identifier _SafeStr_6722 = "_-eY"
 */
