package _SafePkg_1710
{
   [SecureSWF(rename="true")]
   public class _SafeCls_1709
   {
      
      public static const _SafeStr_11063:int = 0;
      
      public static const _SafeStr_11392:int = 1;
      
      public static const _SafeStr_11058:int = 0;
      
      public static const _SafeStr_11123:int = 1;
      
      public static const _SafeStr_11633:int = 2;
      
      public static const _SafeStr_10834:int = 0;
      
      public static const _SafeStr_11685:int = 1;
      
      public static const _SafeStr_11539:int = 2;
      
      public static const _SafeStr_10669:int = 0;
      
      public static const _SafeStr_11533:int = 1;
      
      public static const _SafeStr_11694:int = 2;
      
      private var _mode:int = 0;
      
      private var _SafeStr_9161:int = 1;
      
      private var _SafeStr_8807:int = 1;
      
      private var _SafeStr_9678:int = 1;
      
      public function _SafeCls_1709(param1:int = 0, param2:int = 1, param3:int = 1, param4:int = 1)
      {
         super();
         _mode = param1;
         _SafeStr_9161 = param2;
         _SafeStr_8807 = param3;
         _SafeStr_9678 = param4;
      }
      
      public static function fromFloodSensitivity(param1:int) : _SafeCls_1709
      {
         return new _SafeCls_1709(0,1,1,param1);
      }
      
      public function get mode() : int
      {
         return _mode;
      }
      
      public function get bubbleWidth() : int
      {
         return _SafeStr_9161;
      }
      
      public function get scrollSpeed() : int
      {
         return _SafeStr_8807;
      }
      
      public function get floodSensitivity() : int
      {
         return _SafeStr_9678;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafeStr_8807 = "_-n1p"
 * @identifier _SafeStr_9161 = "_-zS"
 * @identifier _SafeStr_9678 = "_-xI"
 * @identifier _SafeStr_10669 = "_-a1a"
 * @identifier _SafeStr_10834 = "_-4o"
 * @identifier _SafeStr_11058 = "_-L1c"
 * @identifier _SafeStr_11063 = "_-Wk"
 * @identifier _SafeStr_11123 = "_-V26"
 * @identifier _SafeStr_11392 = "_-61X"
 * @identifier _SafeStr_11533 = "_-UF"
 * @identifier _SafeStr_11539 = "_-yg"
 * @identifier _SafeStr_11633 = "_-S1C"
 * @identifier _SafeStr_11685 = "_-H23"
 * @identifier _SafeStr_11694 = "_-M2"
 */
