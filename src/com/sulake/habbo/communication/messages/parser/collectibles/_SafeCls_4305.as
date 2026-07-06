package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4305 implements IMessageParser
   {
      
      private var _SafeStr_6871:String;
      
      private var _walletAddresses:Array;
      
      public function _SafeCls_4305()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6871 = null;
         _walletAddresses = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6871 = param1.readString();
         _walletAddresses = [];
         if(_SafeStr_6871 != "")
         {
            _walletAddresses.push(_SafeStr_6871);
         }
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _walletAddresses.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get walletAddresses() : Array
      {
         return _walletAddresses;
      }
      
      public function get stardustWalletAddress() : String
      {
         return _SafeStr_6871;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4305 = "_-N2u"
 * @identifier _SafeStr_6871 = "_-yv"
 */
