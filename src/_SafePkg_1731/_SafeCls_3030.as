package _SafePkg_1731
{
   [SecureSWF(rename="true")]
   public class _SafeCls_3030
   {
      
      private var _SafeStr_6722:int;
      
      private var _roomName:String;
      
      private var _SafeStr_9042:Boolean = false;
      
      public function _SafeCls_3030(param1:int, param2:String, param3:Boolean)
      {
         super();
         _SafeStr_6722 = param1;
         _roomName = param2;
         _SafeStr_9042 = param3;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get hasControllers() : Boolean
      {
         return _SafeStr_9042;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3030 = "_-f1b"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_9042 = "_-fs"
 */
