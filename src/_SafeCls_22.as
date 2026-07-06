package
{
   import flash.utils.ByteArray;
   
   public class _SafeCls_22
   {
      
      private var _SafeStr_25:int = 0;
      
      private var _SafeStr_26:int = 0;
      
      private var _SafeStr_24:ByteArray;
      
      private const _SafeStr_38:uint = 256;
      
      public function _SafeCls_22(param1:ByteArray = null)
      {
         super();
         this._SafeStr_24 = new ByteArray();
         if(param1)
         {
            this._SafeStr_41(param1);
         }
      }
      
      public function _SafeStr_43() : uint
      {
         return this._SafeStr_38;
      }
      
      public function _SafeStr_41(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 256)
         {
            this._SafeStr_24[_loc2_] = _loc2_;
            _loc2_++;
         }
         _loc3_ = 0;
         _loc2_ = 0;
         while(_loc2_ < 256)
         {
            _loc3_ = _loc3_ + this._SafeStr_24[_loc2_] + param1[_loc2_ % param1.length] & 0xFF;
            _loc4_ = int(this._SafeStr_24[_loc2_]);
            this._SafeStr_24[_loc2_] = this._SafeStr_24[_loc3_];
            this._SafeStr_24[_loc3_] = _loc4_;
            _loc2_++;
         }
         this._SafeStr_25 = 0;
         this._SafeStr_26 = 0;
      }
      
      private function _SafeStr_42() : uint
      {
         var _loc1_:int = 0;
         this._SafeStr_25 = this._SafeStr_25 + 1 & 0xFF;
         this._SafeStr_26 = this._SafeStr_26 + this._SafeStr_24[this._SafeStr_25] & 0xFF;
         _loc1_ = int(this._SafeStr_24[this._SafeStr_25]);
         this._SafeStr_24[this._SafeStr_25] = this._SafeStr_24[this._SafeStr_26];
         this._SafeStr_24[this._SafeStr_26] = _loc1_;
         return this._SafeStr_24[_loc1_ + this._SafeStr_24[this._SafeStr_25] & 0xFF];
      }
      
      public function _SafeStr_45() : uint
      {
         return 1;
      }
      
      public function _SafeStr_37(param1:ByteArray) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            var _temp_2:* = param1;
            var _loc3_:uint = _loc2_++;
            _temp_2[_loc3_] ^= this._SafeStr_42();
         }
      }
      
      public function _SafeStr_39(param1:ByteArray) : void
      {
         this._SafeStr_37(param1);
      }
      
      public function _SafeStr_44() : void
      {
         var _loc1_:uint = 0;
         if(this._SafeStr_24 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this._SafeStr_24.length)
            {
               this._SafeStr_24[_loc1_] = Math.random() * 256;
               _loc1_++;
            }
            this._SafeStr_24.length = 0;
            this._SafeStr_24 = null;
         }
         this._SafeStr_25 = 0;
         this._SafeStr_26 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_22 = "_a_-_-_"
 * @identifier _SafeStr_24 = "_a_-_-_-"
 * @identifier _SafeStr_25 = "_a_-___"
 * @identifier _SafeStr_26 = "_a_---__"
 * @identifier _SafeStr_37 = "_a_-_--_"
 * @identifier _SafeStr_38 = "_a_-__--"
 * @identifier _SafeStr_39 = "_a_---_"
 * @identifier _SafeStr_41 = "_a_-"
 * @identifier _SafeStr_42 = "_a_-__-"
 * @identifier _SafeStr_43 = "_a_--___"
 * @identifier _SafeStr_44 = "_a_-_-"
 * @identifier _SafeStr_45 = "_a_--_-_"
 */
