package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4301 implements IMessageParser
   {
      
      private var _SafeStr_8833:String;
      
      private var _SafeStr_8903:String;
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_4301()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8833 = param1.readString();
         _SafeStr_8903 = param1.readString();
         _SafeStr_7256 = param1.readBoolean();
         return true;
      }
      
      public function get collectionId() : String
      {
         return _SafeStr_8833;
      }
      
      public function get walletAddress() : String
      {
         return _SafeStr_8903;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4301 = "_-T2s"
 * @identifier _SafeStr_7256 = "_-xp"
 * @identifier _SafeStr_8833 = "_-u1M"
 * @identifier _SafeStr_8903 = "_-P25"
 */
