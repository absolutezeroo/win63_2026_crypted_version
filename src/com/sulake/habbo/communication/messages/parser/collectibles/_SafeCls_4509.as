package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4509 extends _SafeCls_2582
   {
      
      private var _SafeStr_9719:String;
      
      private var _SafeStr_9077:String;
      
      public function _SafeCls_4509(param1:IMessageDataWrapper)
      {
         super(param1);
         _SafeStr_9719 = param1.readString();
         _SafeStr_9077 = param1.readString();
      }
      
      public function get setId() : String
      {
         return _SafeStr_9719;
      }
      
      public function get defaultCollectionName() : String
      {
         return _SafeStr_9077;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_4509 = "_-D1E"
 * @identifier _SafeStr_9077 = "_-M12"
 * @identifier _SafeStr_9719 = "_-O14"
 */
