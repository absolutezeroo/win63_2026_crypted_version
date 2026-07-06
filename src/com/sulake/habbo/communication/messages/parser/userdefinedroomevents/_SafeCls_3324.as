package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3210;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3324 implements IMessageParser
   {
      
      private var _localizationKey:String;
      
      private var _parameters:Array;
      
      public function _SafeCls_3324()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _localizationKey = null;
         _parameters = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _localizationKey = param1.readString();
         _parameters = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _parameters.push(new _SafeCls_3210(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get localizationKey() : String
      {
         return _localizationKey;
      }
      
      public function get parameters() : Array
      {
         return _parameters;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3210 = "_-71G"
 * @identifier _SafeCls_3324 = "_-of"
 */
