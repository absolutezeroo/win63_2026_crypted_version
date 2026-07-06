package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class Game2PlayerData implements _SafeCls_47
   {
      
      private var _SafeStr_8684:int;
      
      private var _userName:String;
      
      private var _figureString:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_9381:int;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function Game2PlayerData()
      {
         super();
      }
      
      public function dispose() : void
      {
         _userName = null;
         _figureString = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_8684 = param1.readInteger();
         _userName = param1.readString();
         _figureString = param1.readString();
         _SafeStr_4645 = param1.readString();
         _SafeStr_9381 = param1.readInteger();
      }
      
      public function toString() : String
      {
         return "[Game Player] " + _SafeStr_8684 + ": " + _userName;
      }
      
      public function get referenceId() : int
      {
         return _SafeStr_8684;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_9381;
      }
      
      public function get isDisposed() : Boolean
      {
         return _SafeStr_5769;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_8684 = "_-L2v"
 * @identifier _SafeStr_9381 = "_-L2J"
 */
