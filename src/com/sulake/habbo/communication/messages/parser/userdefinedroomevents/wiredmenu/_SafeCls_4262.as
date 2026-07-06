package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4262 implements IMessageParser
   {
      
      public static var _SafeStr_10452:int = 0;
      
      public static var _SafeStr_11308:int = 1;
      
      public static var _SafeStr_10467:int = 2;
      
      private var _errorCode:int;
      
      public function _SafeCls_4262()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _errorCode = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _errorCode = param1.readShort();
         return true;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4262 = "_-v1L"
 * @identifier _SafeStr_10452 = "_-T2"
 * @identifier _SafeStr_10467 = "_-r1f"
 * @identifier _SafeStr_11308 = "_-i1Q"
 */
