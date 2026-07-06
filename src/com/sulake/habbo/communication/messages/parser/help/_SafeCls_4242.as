package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4242 implements IMessageParser
   {
      
      public static const _SafeStr_10836:int = 0;
      
      public static const _SafeStr_11430:int = 1;
      
      public static const _SafeStr_11690:int = 2;
      
      public static const _SafeStr_11705:int = 3;
      
      public static const _SafeStr_11266:int = 4;
      
      public static const _SafeStr_10662:int = 5;
      
      private var _status:Array;
      
      public function _SafeCls_4242()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _status = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _status = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _status.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get status() : Array
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4242 = "_-W2W"
 * @identifier _SafeStr_10662 = "_-o1O"
 * @identifier _SafeStr_10836 = "_-S2Z"
 * @identifier _SafeStr_11266 = "_-og"
 * @identifier _SafeStr_11430 = "_-1G"
 * @identifier _SafeStr_11690 = "_-hx"
 * @identifier _SafeStr_11705 = "_-Y1q"
 */
