package com.sulake.core.communication.wireformat
{
   import com.hurlant.util._SafeCls_69;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.ByteArray;
   
   [SecureSWF(rename="true")]
   internal final class _SafeCls_4374 implements IMessageDataWrapper
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4556:ByteArray;
      
      public function _SafeCls_4374(param1:int, param2:ByteArray)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4556 = param2;
      }
      
      public function getID() : int
      {
         return _SafeStr_4872;
      }
      
      public function readString() : String
      {
         return _SafeStr_4556.readUTF();
      }
      
      public function readInteger() : int
      {
         return _SafeStr_4556.readInt();
      }
      
      public function readLong() : Number
      {
         var _loc2_:uint = _SafeStr_4556.readUnsignedInt();
         var _loc3_:uint = _SafeStr_4556.readUnsignedInt();
         var _loc1_:Boolean = !!(_loc2_ & 0x80000000);
         if(_loc1_)
         {
            _loc2_ = uint(~_loc2_ & 0x7FFFFFFF);
            _loc3_ = ~_loc3_ + 1;
            if(_loc3_ == 0)
            {
               _loc2_ += 1;
            }
         }
         var _loc4_:Number = _loc2_ * 4294967296 + _loc3_;
         if(_loc1_)
         {
            _loc4_ = -_loc4_;
         }
         return _loc4_;
      }
      
      public function readBoolean() : Boolean
      {
         return _SafeStr_4556.readBoolean();
      }
      
      public function readShort() : int
      {
         return _SafeStr_4556.readShort();
      }
      
      public function readByte() : int
      {
         return _SafeStr_4556.readByte();
      }
      
      public function readFloat() : Number
      {
         return _SafeStr_4556.readFloat();
      }
      
      public function readDouble() : Number
      {
         return _SafeStr_4556.readDouble();
      }
      
      public function get bytesAvailable() : uint
      {
         return _SafeStr_4556.bytesAvailable;
      }
      
      public function toString() : String
      {
         return "id=" + _SafeStr_4872 + ", pos=" + _SafeStr_4556.position + ", data=" + _SafeCls_69.fromArray(_SafeStr_4556,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_69 = "_-nm"
 * @identifier _SafeCls_4374 = "_-bH"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4872 = "_-fR"
 */
