package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests
{
   import _SafePkg_3188.ChestStorage;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4239 implements IMessageParser
   {
      
      private var _chestId:int;
      
      private var _SafeStr_7410:Vector.<int>;
      
      private var _SafeStr_7082:Vector.<ChestStorage>;
      
      public function _SafeCls_4239()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _chestId = 0;
         _SafeStr_7410 = null;
         _SafeStr_7082 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         _chestId = param1.readInteger();
         _SafeStr_7410 = new Vector.<int>();
         _SafeStr_7082 = new Vector.<ChestStorage>();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _SafeStr_7410.push(param1.readInteger());
            _loc4_++;
         }
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _SafeStr_7082.push(new ChestStorage(param1));
            _loc4_++;
         }
         return true;
      }
      
      public function get removedIds() : Vector.<int>
      {
         return _SafeStr_7410;
      }
      
      public function get addedStorage() : Vector.<ChestStorage>
      {
         return _SafeStr_7082;
      }
      
      public function get chestId() : int
      {
         return _chestId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4239 = "_-js"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_7082 = "_-Ts"
 * @identifier _SafeStr_7410 = "_-32Q"
 */
