package com.sulake.habbo.room.utils
{
   import com.sulake.habbo.room.ISelectedRoomObjectData;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1738 implements ISelectedRoomObjectData
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4689:int = 0;
      
      private var _SafeStr_9836:String = "";
      
      private var _SafeStr_4725:Vector3d = null;
      
      private var _SafeStr_5422:Vector3d = null;
      
      private var _SafeStr_8605:int = 0;
      
      private var _SafeStr_9184:String = null;
      
      private var _SafeStr_6565:IStuffData = null;
      
      private var _SafeStr_4597:int = -1;
      
      private var _animFrame:int = -1;
      
      private var _SafeStr_4924:String = null;
      
      public function _SafeCls_1738(param1:int, param2:int, param3:String, param4:IVector3d, param5:IVector3d, param6:int = 0, param7:String = null, param8:IStuffData = null, param9:int = -1, param10:int = -1, param11:String = null)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4689 = param2;
         _SafeStr_9836 = param3;
         _SafeStr_4725 = new Vector3d();
         _SafeStr_4725.assign(param4);
         _SafeStr_5422 = new Vector3d();
         _SafeStr_5422.assign(param5);
         _SafeStr_8605 = param6;
         _SafeStr_9184 = param7;
         _SafeStr_6565 = param8;
         _SafeStr_4597 = param9;
         _animFrame = param10;
         _SafeStr_4924 = param11;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get operation() : String
      {
         return _SafeStr_9836;
      }
      
      public function get loc() : Vector3d
      {
         return _SafeStr_4725;
      }
      
      public function get dir() : Vector3d
      {
         return _SafeStr_5422;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get instanceData() : String
      {
         return _SafeStr_9184;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get animFrame() : int
      {
         return _animFrame;
      }
      
      public function get posture() : String
      {
         return _SafeStr_4924;
      }
      
      public function dispose() : void
      {
         _SafeStr_4725 = null;
         _SafeStr_5422 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1738 = "_-U2D"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4924 = "_-B2v"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_9184 = "_-m11"
 * @identifier _SafeStr_9836 = "_-9M"
 */
