package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4483
   {
      
      private var _SafeStr_8227:String;
      
      private var _status:int;
      
      private var _SafeStr_7712:int;
      
      private var _SafeStr_9319:int;
      
      private var _SafeStr_8863:Number;
      
      private var _SafeStr_10117:Number;
      
      private var _SafeStr_9521:Number;
      
      private var _SafeStr_9996:Number;
      
      private var _SafeStr_9049:String;
      
      private var _productCode:String;
      
      private var _SafeStr_9819:String;
      
      private var _SafeStr_8968:_SafeCls_4509;
      
      public function _SafeCls_4483(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8227 = param1.readString();
         _status = param1.readInteger();
         _SafeStr_7712 = param1.readInteger();
         _SafeStr_9319 = param1.readInteger();
         _SafeStr_8863 = param1.readLong();
         _SafeStr_10117 = param1.readLong();
         _SafeStr_9521 = param1.readLong();
         _SafeStr_9996 = param1.readLong();
         _SafeStr_9049 = param1.readString();
         _productCode = param1.readString();
         _SafeStr_9819 = param1.readString();
         _SafeStr_8968 = new _SafeCls_4509(param1);
      }
      
      public function get claimId() : String
      {
         return _SafeStr_8227;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get claimedAmount() : int
      {
         return _SafeStr_7712;
      }
      
      public function get claimLimit() : int
      {
         return _SafeStr_9319;
      }
      
      public function get validFrom() : Number
      {
         return _SafeStr_8863;
      }
      
      public function get validTo() : Number
      {
         return _SafeStr_10117;
      }
      
      public function get createdAt() : Number
      {
         return _SafeStr_9521;
      }
      
      public function get updatedAt() : Number
      {
         return _SafeStr_9996;
      }
      
      public function get collection() : String
      {
         return _SafeStr_9049;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get wallet() : String
      {
         return _SafeStr_9819;
      }
      
      public function get claimItem() : _SafeCls_4509
      {
         return _SafeStr_8968;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4483 = "_-wl"
 * @identifier _SafeCls_4509 = "_-D1E"
 * @identifier _SafeStr_7712 = "_-Dt"
 * @identifier _SafeStr_8227 = "_-B1s"
 * @identifier _SafeStr_8863 = "_-MQ"
 * @identifier _SafeStr_8968 = "_-KT"
 * @identifier _SafeStr_9049 = "_-5o"
 * @identifier _SafeStr_9319 = "_-me"
 * @identifier _SafeStr_9521 = "_-A1D"
 * @identifier _SafeStr_9819 = "_-vk"
 * @identifier _SafeStr_9996 = "_-Mh"
 * @identifier _SafeStr_10117 = "_-TR"
 */
