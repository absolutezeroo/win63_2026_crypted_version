package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   public class _SafeCls_2964 implements IMessageParser
   {
      
      private var _allVariablesHash:int;
      
      private var _SafeStr_7945:Boolean;
      
      private var _SafeStr_7348:Vector.<String>;
      
      private var _SafeStr_7452:Dictionary;
      
      public function _SafeCls_2964()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _allVariablesHash = 0;
         _SafeStr_7945 = false;
         _SafeStr_7348 = null;
         _SafeStr_7452 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:WiredVariable = null;
         _allVariablesHash = param1.readInteger();
         _SafeStr_7945 = param1.readBoolean();
         var _loc2_:int = param1.readInteger();
         _SafeStr_7348 = new Vector.<String>();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _SafeStr_7348.push(param1.readString());
            _loc5_++;
         }
         var _loc3_:int = param1.readInteger();
         _SafeStr_7452 = new Dictionary();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = param1.readInteger();
            _loc4_ = new WiredVariable(param1);
            _SafeStr_7452[_loc4_] = _loc6_;
            _loc5_++;
         }
         return true;
      }
      
      public function get isLastChunk() : Boolean
      {
         return _SafeStr_7945;
      }
      
      public function get removedVariables() : Vector.<String>
      {
         return _SafeStr_7348;
      }
      
      public function get addedOrUpdated() : Dictionary
      {
         return _SafeStr_7452;
      }
      
      public function get allVariablesHash() : int
      {
         return _allVariablesHash;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2964 = "_-f1a"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_7348 = "_-51q"
 * @identifier _SafeStr_7452 = "_-t1M"
 * @identifier _SafeStr_7945 = "_-41Y"
 */
