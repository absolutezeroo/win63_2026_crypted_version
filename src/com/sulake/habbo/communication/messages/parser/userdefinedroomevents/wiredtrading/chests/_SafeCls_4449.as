package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests
{
   import _SafePkg_3188.ChestStorage;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4449 implements IMessageParser
   {
      
      private var _chestId:int;
      
      private var _SafeStr_7588:int;
      
      private var _SafeStr_8178:int;
      
      private var _SafeStr_7132:Vector.<ChestStorage>;
      
      public function _SafeCls_4449()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _chestId = 0;
         _SafeStr_7588 = 0;
         _SafeStr_8178 = 0;
         _SafeStr_7132 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _chestId = param1.readInteger();
         _SafeStr_7588 = param1.readInteger();
         _SafeStr_8178 = param1.readInteger();
         _SafeStr_7132 = new Vector.<ChestStorage>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7132.push(new ChestStorage(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get chestId() : int
      {
         return _chestId;
      }
      
      public function get totalFragments() : int
      {
         return _SafeStr_7588;
      }
      
      public function get fragmentNo() : int
      {
         return _SafeStr_8178;
      }
      
      public function get storageChunk() : Vector.<ChestStorage>
      {
         return _SafeStr_7132;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4449 = "_-3q"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_7132 = "_-Q2j"
 * @identifier _SafeStr_7588 = "_-t2"
 * @identifier _SafeStr_8178 = "_-I2v"
 */
