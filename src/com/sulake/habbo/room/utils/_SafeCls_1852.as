package com.sulake.habbo.room.utils
{
   import com.sulake.room.utils.IVector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1852
   {
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_4556:XML;
      
      private var _SafeStr_7517:String = null;
      
      private var _SafeStr_8099:String = null;
      
      private var _SafeStr_7601:String = null;
      
      private var _SafeStr_9922:IVector3d;
      
      public function _SafeCls_1852(param1:int, param2:XML)
      {
         super();
         _SafeStr_6722 = param1;
         _SafeStr_4556 = param2;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get data() : XML
      {
         return _SafeStr_4556;
      }
      
      public function get floorType() : String
      {
         return _SafeStr_7517;
      }
      
      public function set floorType(param1:String) : void
      {
         _SafeStr_7517 = param1;
      }
      
      public function get wallType() : String
      {
         return _SafeStr_8099;
      }
      
      public function set wallType(param1:String) : void
      {
         _SafeStr_8099 = param1;
      }
      
      public function get landscapeType() : String
      {
         return _SafeStr_7601;
      }
      
      public function set landscapeType(param1:String) : void
      {
         _SafeStr_7601 = param1;
      }
      
      public function get cameraInitPosition() : IVector3d
      {
         return _SafeStr_9922;
      }
      
      public function set cameraInitPosition(param1:IVector3d) : void
      {
         _SafeStr_9922 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1852 = "_-k1n"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7517 = "_-110"
 * @identifier _SafeStr_7601 = "_-d1"
 * @identifier _SafeStr_8099 = "_-Pm"
 * @identifier _SafeStr_9922 = "_-gc"
 */
