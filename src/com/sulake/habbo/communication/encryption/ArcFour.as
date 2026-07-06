package com.sulake.habbo.communication.encryption
{
   import com.sulake.core.communication.encryption.IEncryption;
   import flash.utils.ByteArray;
   
   public class ArcFour implements IEncryption
   {
      
      private var i:uint = 0;
      
      private var j:uint = 0;
      
      private var sbox:Vector.<uint>;
      
      private var _SafeStr_9542:uint;
      
      private var _SafeStr_10096:uint;
      
      private var _SafeStr_10081:Vector.<uint>;
      
      public function ArcFour()
      {
         super();
         sbox = new Vector.<uint>();
      }
      
      public function init(param1:ByteArray) : void
      {
         var _loc2_:* = 0;
         var _loc3_:uint = param1.length;
         i = 0;
         while(i < 256)
         {
            sbox[i] = i;
            i = i + 1;
         }
         j = 0;
         i = 0;
         while(i < 256)
         {
            j = (j + sbox[i] + param1[i % _loc3_]) % 256;
            _loc2_ = sbox[i];
            sbox[i] = sbox[j];
            sbox[j] = _loc2_;
            i = i + 1;
         }
         i = 0;
         j = 0;
      }
      
      public function encipher(param1:ByteArray) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            var _loc3_:uint = _loc2_++;
            var _loc4_:int = param1[_loc3_] ^ next();
            param1[_loc3_] = _loc4_;
         }
      }
      
      public function decipher(param1:ByteArray) : void
      {
         encipher(param1);
      }
      
      private function next() : uint
      {
         i = i + 1 & 0xFF;
         j = j + sbox[i] & 0xFF;
         var _loc1_:int = int(sbox[i]);
         sbox[i] = sbox[j];
         sbox[j] = _loc1_;
         return sbox[_loc1_ + sbox[i] & 0xFF];
      }
      
      public function mark() : void
      {
         _SafeStr_9542 = i;
         _SafeStr_10096 = j;
         _SafeStr_10081 = sbox.concat();
      }
      
      public function reset() : void
      {
         i = _SafeStr_9542;
         j = _SafeStr_10096;
         sbox = _SafeStr_10081.concat();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9542 = "_-XQ"
 * @identifier _SafeStr_10081 = "_-B24"
 * @identifier _SafeStr_10096 = "_-Qv"
 */
