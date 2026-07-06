package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2538._SafeCls_4476;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4364 implements IMessageParser
   {
      
      private var _SafeStr_6984:Vector.<_SafeCls_4476> = null;
      
      public function _SafeCls_4364()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6984 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6984 = new Vector.<_SafeCls_4476>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6984.push(new _SafeCls_4476(param1));
            _loc3_ += 1;
         }
         return true;
      }
      
      public function get errors() : Vector.<_SafeCls_4476>
      {
         return _SafeStr_6984;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4364 = "_-m19"
 * @identifier _SafeCls_4476 = "_-Qa"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_6984 = "_-9G"
 */
