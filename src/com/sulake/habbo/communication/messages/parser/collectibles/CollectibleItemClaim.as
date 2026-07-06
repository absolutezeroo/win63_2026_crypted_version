package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class CollectibleItemClaim
   {
      
      public static var _SafeStr_10261:int = 0;
      
      public static var _SafeStr_11151:int = 1;
      
      private var _SafeStr_8227:String;
      
      private var _SafeStr_7712:int;
      
      private var _SafeStr_9319:int;
      
      private var _status:int;
      
      public function CollectibleItemClaim(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8227 = param1.readString();
         _SafeStr_7712 = param1.readInteger();
         _SafeStr_9319 = param1.readInteger();
         _status = param1.readShort();
      }
      
      public function get claimId() : String
      {
         return _SafeStr_8227;
      }
      
      public function get claimedAmount() : int
      {
         return _SafeStr_7712;
      }
      
      public function set claimedAmount(param1:int) : void
      {
         _SafeStr_7712 = param1;
      }
      
      public function get claimLimit() : int
      {
         return _SafeStr_9319;
      }
      
      public function get status() : int
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7712 = "_-Dt"
 * @identifier _SafeStr_8227 = "_-B1s"
 * @identifier _SafeStr_9319 = "_-me"
 * @identifier _SafeStr_10261 = "_-f1r"
 * @identifier _SafeStr_11151 = "_-T1o"
 */
