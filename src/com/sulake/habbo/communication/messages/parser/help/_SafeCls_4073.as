package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4073 implements IMessageParser
   {
      
      private var _onDuty:Boolean;
      
      private var _SafeStr_10042:int;
      
      private var _SafeStr_8810:int;
      
      private var _SafeStr_9310:int;
      
      public function _SafeCls_4073()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _onDuty = param1.readBoolean();
         _SafeStr_10042 = param1.readInteger();
         _SafeStr_8810 = param1.readInteger();
         _SafeStr_9310 = param1.readInteger();
         return true;
      }
      
      public function get onDuty() : Boolean
      {
         return _onDuty;
      }
      
      public function get helpersOnDuty() : int
      {
         return _SafeStr_8810;
      }
      
      public function get guardiansOnDuty() : int
      {
         return _SafeStr_9310;
      }
      
      public function get guidesOnDuty() : int
      {
         return _SafeStr_10042;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4073 = "_-rN"
 * @identifier _SafeStr_8810 = "_-Yu"
 * @identifier _SafeStr_9310 = "_-c1N"
 * @identifier _SafeStr_10042 = "_-1r"
 */
