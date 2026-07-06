package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2841 implements IMessageParser
   {
      
      private var _SafeStr_9582:int;
      
      private var _requesterName:String;
      
      private var _SafeStr_10037:String;
      
      private var _SafeStr_10146:int;
      
      private var _guideName:String;
      
      private var _SafeStr_8789:String;
      
      public function _SafeCls_2841()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9582 = param1.readInteger();
         _requesterName = param1.readString();
         _SafeStr_10037 = param1.readString();
         _SafeStr_10146 = param1.readInteger();
         _guideName = param1.readString();
         _SafeStr_8789 = param1.readString();
         return true;
      }
      
      public function get requesterUserId() : int
      {
         return _SafeStr_9582;
      }
      
      public function get requesterName() : String
      {
         return _requesterName;
      }
      
      public function get requesterFigure() : String
      {
         return _SafeStr_10037;
      }
      
      public function get guideUserId() : int
      {
         return _SafeStr_10146;
      }
      
      public function get guideName() : String
      {
         return _guideName;
      }
      
      public function get guideFigure() : String
      {
         return _SafeStr_8789;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2841 = "_-px"
 * @identifier _SafeStr_8789 = "_-C27"
 * @identifier _SafeStr_9582 = "_-B1D"
 * @identifier _SafeStr_10037 = "_-42A"
 * @identifier _SafeStr_10146 = "_-M1v"
 */
