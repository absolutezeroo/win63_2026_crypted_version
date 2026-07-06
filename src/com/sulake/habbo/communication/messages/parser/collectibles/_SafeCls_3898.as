package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3898
   {
      
      private var _productCode:String;
      
      private var _SafeStr_10047:int;
      
      private var _SafeStr_9197:Boolean;
      
      private var _SafeStr_9396:Boolean;
      
      private var _SafeStr_10003:int;
      
      private var _SafeStr_9385:int;
      
      private var _SafeStr_9040:_SafeCls_2582;
      
      public function _SafeCls_3898(param1:IMessageDataWrapper)
      {
         super();
         _productCode = param1.readString();
         _SafeStr_10047 = param1.readInteger();
         _SafeStr_9197 = param1.readBoolean();
         _SafeStr_9396 = param1.readBoolean();
         _SafeStr_10003 = param1.readInteger();
         _SafeStr_9385 = param1.readInteger();
         _SafeStr_9040 = new _SafeCls_2582(param1);
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get emeraldPrice() : int
      {
         return _SafeStr_10047;
      }
      
      public function get isFeatured() : Boolean
      {
         return _SafeStr_9197;
      }
      
      public function get isLimited() : Boolean
      {
         return _SafeStr_9396;
      }
      
      public function get mintLimit() : int
      {
         return _SafeStr_10003;
      }
      
      public function get mintedCount() : int
      {
         return _SafeStr_9385;
      }
      
      public function get productInfo() : _SafeCls_2582
      {
         return _SafeStr_9040;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_3898 = "_-F18"
 * @identifier _SafeStr_9040 = "_-E1u"
 * @identifier _SafeStr_9197 = "_-S2Y"
 * @identifier _SafeStr_9385 = "_-89"
 * @identifier _SafeStr_9396 = "_-5N"
 * @identifier _SafeStr_10003 = "_-z1R"
 * @identifier _SafeStr_10047 = "_-wC"
 */
