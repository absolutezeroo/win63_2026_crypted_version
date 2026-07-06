package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3210
   {
      
      private var _key:String;
      
      private var _SafeStr_4717:String;
      
      public function _SafeCls_3210(param1:IMessageDataWrapper)
      {
         super();
         _key = param1.readString();
         _SafeStr_4717 = param1.readString();
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3210 = "_-71G"
 * @identifier _SafeStr_4717 = "_-ie"
 */
