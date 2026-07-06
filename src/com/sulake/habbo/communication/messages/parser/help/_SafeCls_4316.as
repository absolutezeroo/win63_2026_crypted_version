package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4316 implements IMessageParser
   {
      
      private static const _SafeStr_10977:int = 0;
      
      private static const _SafeStr_10666:int = 1;
      
      private static const _SafeStr_10825:int = 2;
      
      private static const _SafeStr_11390:int = 3;
      
      private var _SafeStr_5699:int = -1;
      
      public function _SafeCls_4316()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5699 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         return true;
      }
      
      public function get localizationCode() : String
      {
         switch(_SafeStr_5699)
         {
            case 0:
               return "sent";
            case 1:
               return "blocked";
            case 2:
               return "nochat";
            case 3:
               return "alreadyreported";
            default:
               return "invalid";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4316 = "_-F10"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_10666 = "_-PT"
 * @identifier _SafeStr_10825 = "_-Px"
 * @identifier _SafeStr_10977 = "_-L2Y"
 * @identifier _SafeStr_11390 = "_-n7"
 */
