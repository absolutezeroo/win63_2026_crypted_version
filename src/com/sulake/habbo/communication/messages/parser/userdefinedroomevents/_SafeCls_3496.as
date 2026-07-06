package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_3496 implements IMessageParser
   {
      
      private var _SafeStr_6575:Boolean;
      
      private var _SafeStr_7474:Vector.<String>;
      
      public function _SafeCls_3496()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6575 = false;
         _SafeStr_7474 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_6575 = param1.readBoolean();
         _SafeStr_7474 = new Vector.<String>();
         if(param1.bytesAvailable > 0)
         {
            _loc2_ = param1.readInteger();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _SafeStr_7474.push(param1.readString());
               _loc3_ += 1;
            }
         }
         return true;
      }
      
      public function get hasClickUserWired() : Boolean
      {
         return _SafeStr_6575;
      }
      
      public function get enabledAchievements() : Vector.<String>
      {
         return _SafeStr_7474;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3496 = "_-SJ"
 * @identifier _SafeStr_6575 = "_-613"
 * @identifier _SafeStr_7474 = "_-U2I"
 */
