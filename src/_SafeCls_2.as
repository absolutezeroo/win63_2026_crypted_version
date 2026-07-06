package
{
   import flash.utils.ByteArray;
   
   public class _SafeCls_2
   {
      
      private var i:int = 0;
      
      private var _SafeStr_6:int = 0;
      
      private var _SafeStr_5:ByteArray;
      
      private const _SafeStr_14:uint = 256;
      
      public function _SafeCls_2(param1:ByteArray = null)
      {
         super();
         this._SafeStr_5 = new ByteArray();
         if(param1)
         {
            this._SafeStr_9(param1);
         }
      }
      
      public function _SafeStr_16() : uint
      {
         return this._SafeStr_14;
      }
      
      public function _SafeStr_9(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 256)
         {
            this._SafeStr_5[_loc2_] = _loc2_;
            _loc2_++;
         }
         _loc3_ = 0;
         _loc2_ = 0;
         while(_loc2_ < 256)
         {
            _loc3_ = _loc3_ + this._SafeStr_5[_loc2_] + param1[_loc2_ % param1.length] & 0xFF;
            _loc4_ = int(this._SafeStr_5[_loc2_]);
            this._SafeStr_5[_loc2_] = this._SafeStr_5[_loc3_];
            this._SafeStr_5[_loc3_] = _loc4_;
            _loc2_++;
         }
         this.i = 0;
         this._SafeStr_6 = 0;
      }
      
      private function _SafeStr_10() : uint
      {
         var _loc1_:int = 0;
         this.i = this.i + 1 & 0xFF;
         this._SafeStr_6 = this._SafeStr_6 + this._SafeStr_5[this.i] & 0xFF;
         _loc1_ = int(this._SafeStr_5[this.i]);
         this._SafeStr_5[this.i] = this._SafeStr_5[this._SafeStr_6];
         this._SafeStr_5[this._SafeStr_6] = _loc1_;
         return this._SafeStr_5[_loc1_ + this._SafeStr_5[this.i] & 0xFF];
      }
      
      public function _SafeStr_17() : uint
      {
         return 1;
      }
      
      public function _SafeStr_11(param1:ByteArray) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            var _temp_2:* = param1;
            var _loc3_:uint = _loc2_++;
            _temp_2[_loc3_] ^= this._SafeStr_10();
         }
      }
      
      public function _SafeStr_13(param1:ByteArray) : void
      {
         this._SafeStr_11(param1);
      }
      
      public function _SafeStr_15() : void
      {
         var _loc1_:uint = 0;
         if(this._SafeStr_5 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this._SafeStr_5.length)
            {
               this._SafeStr_5[_loc1_] = Math.random() * 256;
               _loc1_++;
            }
            this._SafeStr_5.length = 0;
            this._SafeStr_5 = null;
         }
         this.i = 0;
         this._SafeStr_6 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2 = "_o_-__"
 * @identifier _SafeStr_5 = "_o_-__-"
 * @identifier _SafeStr_6 = "_o_-___"
 * @identifier _SafeStr_9 = "_o_-_-"
 * @identifier _SafeStr_10 = "_o_--__"
 * @identifier _SafeStr_11 = "_o_-____"
 * @identifier _SafeStr_13 = "_o_-___-"
 * @identifier _SafeStr_14 = "_o_-"
 * @identifier _SafeStr_15 = "_o_---"
 * @identifier _SafeStr_16 = "_o_-_"
 * @identifier _SafeStr_17 = "_o_-__-_"
 */
