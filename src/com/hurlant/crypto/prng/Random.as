package com.hurlant.crypto.prng
{
   import com.hurlant.util._SafeCls_4190;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.text.Font;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class Random
   {
      
      private var state:IPRNG;
      
      private var ready:Boolean = false;
      
      private var _SafeStr_4845:ByteArray;
      
      private var _SafeStr_7291:int;
      
      private var pptr:int;
      
      private var seeded:Boolean = false;
      
      public function Random(param1:Class = null)
      {
         var _loc2_:* = 0;
         super();
         if(param1 == null)
         {
            param1 = ARC4;
         }
         state = new param1() as IPRNG;
         _SafeStr_7291 = state.getPoolSize();
         _SafeStr_4845 = new ByteArray();
         pptr = 0;
         while(pptr < _SafeStr_7291)
         {
            _loc2_ = uint(65536 * Math.random());
            _SafeStr_4845[pptr++] = _loc2_ >>> 8;
            _SafeStr_4845[pptr++] = _loc2_ & 0xFF;
         }
         pptr = 0;
         seed();
      }
      
      public function seed(param1:int = 0) : void
      {
         if(param1 == 0)
         {
            param1 = new Date().getTime();
         }
         var _loc2_:Number = pptr++;
         var _loc3_:int = _SafeStr_4845[_loc2_] ^ param1 & 0xFF;
         _SafeStr_4845[_loc2_] = _loc3_;
         _SafeStr_4845[pptr++] ^= param1 >> 8 & 0xFF;
         _SafeStr_4845[pptr++] ^= param1 >> 16 & 0xFF;
         _SafeStr_4845[pptr++] ^= param1 >> 24 & 0xFF;
         pptr %= _SafeStr_7291;
         seeded = true;
      }
      
      public function autoSeed() : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUnsignedInt(System.totalMemory);
         _loc2_.writeUTF(Capabilities.serverString);
         _loc2_.writeUnsignedInt(getTimer());
         _loc2_.writeUnsignedInt(new Date().getTime());
         var _loc1_:Array = Font.enumerateFonts(true);
         for each(var _loc3_ in _loc1_)
         {
            _loc2_.writeUTF(_loc3_.fontName);
            _loc2_.writeUTF(_loc3_.fontStyle);
            _loc2_.writeUTF(_loc3_.fontType);
         }
         _loc2_.position = 0;
         while(_loc2_.bytesAvailable >= 4)
         {
            seed(_loc2_.readUnsignedInt());
         }
      }
      
      public function nextBytes(param1:ByteArray, param2:int) : void
      {
         while(param2--)
         {
            param1.writeByte(nextByte());
         }
      }
      
      public function nextByte() : int
      {
         if(!ready)
         {
            if(!seeded)
            {
               autoSeed();
            }
            state.init(_SafeStr_4845);
            _SafeStr_4845.length = 0;
            pptr = 0;
            ready = true;
         }
         return state.next();
      }
      
      public function dispose() : void
      {
         var _loc1_:* = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_4845.length)
         {
            _SafeStr_4845[_loc1_] = Math.random() * 256;
            _loc1_++;
         }
         _SafeStr_4845.length = 0;
         _SafeStr_4845 = null;
         state.dispose();
         state = null;
         _SafeStr_7291 = 0;
         pptr = 0;
         _SafeCls_4190.gc();
      }
      
      public function toString() : String
      {
         return "random-" + state.toString();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4190 = "_-P2"
 * @identifier _SafeStr_4845 = "_-A2G"
 * @identifier _SafeStr_7291 = "_-Nu"
 */
