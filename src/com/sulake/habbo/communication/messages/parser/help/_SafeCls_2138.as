package com.sulake.habbo.communication.messages.parser.help
{
   import _SafePkg_2970._SafeCls_2969;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2138 implements IMessageParser
   {
      
      public static const _SafeStr_11620:int = 0;
      
      public static const _SafeStr_11272:int = 1;
      
      public static const _SafeStr_11513:int = 2;
      
      public static const _SafeStr_11567:int = 3;
      
      private var _SafeStr_7750:int;
      
      private var _SafeStr_8024:_SafeCls_2969;
      
      public function _SafeCls_2138()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8024 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7750 = param1.readInteger();
         if(_SafeStr_7750 == 1)
         {
            _SafeStr_8024 = new _SafeCls_2969(param1);
         }
         return true;
      }
      
      public function get statusCode() : int
      {
         return _SafeStr_7750;
      }
      
      public function get pendingTicket() : _SafeCls_2969
      {
         return _SafeStr_8024;
      }
      
      public function get localizationCode() : String
      {
         switch(_SafeStr_7750 - 2)
         {
            case 0:
               return "blocked";
            case 1:
               return "tooquick";
            default:
               return "";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2138 = "_-A13"
 * @identifier _SafeCls_2969 = "_-NJ"
 * @identifier _SafePkg_2970 = "_-d1j"
 * @identifier _SafeStr_7750 = "_-81o"
 * @identifier _SafeStr_8024 = "_-62c"
 * @identifier _SafeStr_11272 = "_-A1o"
 * @identifier _SafeStr_11513 = "_-E2U"
 * @identifier _SafeStr_11567 = "_-Hw"
 * @identifier _SafeStr_11620 = "_-hn"
 */
