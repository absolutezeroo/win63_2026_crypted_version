package _SafePkg_2942
{
   import _SafePkg_2437._SafeCls_2694;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3521 implements IMessageParser
   {
      
      private var _SafeStr_8834:int = 0;
      
      private var _SafeStr_5957:Array = [];
      
      private var _SafeStr_7108:int = 0;
      
      private var _SafeStr_6008:Boolean = false;
      
      public function _SafeCls_3521()
      {
         super();
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
      
      public function get presetCount() : int
      {
         return _SafeStr_5957.length;
      }
      
      public function get selectedPresetId() : int
      {
         return _SafeStr_8834;
      }
      
      public function getPreset(param1:int) : _SafeCls_2694
      {
         if(param1 < 0 || param1 >= presetCount)
         {
            return null;
         }
         return _SafeStr_5957[param1];
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_6008;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5957 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:_SafeCls_2694 = null;
         var _loc4_:int = param1.readInteger();
         _SafeStr_8834 = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc7_ = param1.readInteger();
            _loc9_ = param1.readInteger();
            _loc6_ = param1.readString();
            _loc2_ = parseInt(_loc6_.substr(1),16);
            _loc3_ = param1.readInteger();
            _loc8_ = new _SafeCls_2694(_loc7_);
            _loc8_.type = _loc9_;
            _loc8_.color = _loc2_;
            _loc8_.light = _loc3_;
            _loc8_.setReadOnly();
            _SafeStr_5957.push(_loc8_);
            _loc5_++;
         }
         _SafeStr_6008 = param1.readBoolean();
         _SafeStr_7108 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2694 = "_-D1h"
 * @identifier _SafeCls_3521 = "_-91A"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_5957 = "_-C2R"
 * @identifier _SafeStr_6008 = "_-D1n"
 * @identifier _SafeStr_7108 = "_-Q9"
 * @identifier _SafeStr_8834 = "_-H2m"
 */
