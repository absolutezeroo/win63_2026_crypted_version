package com.sulake.habbo.room.utils
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2114
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_8605:int = 0;
      
      private var _SafeStr_4778:String = null;
      
      private var _SafeStr_4725:Vector3d = new Vector3d();
      
      private var _SafeStr_5422:Vector3d = new Vector3d();
      
      private var _SafeStr_4597:int = 0;
      
      private var _SafeStr_4556:IStuffData = null;
      
      private var _SafeStr_7590:Number = NaN;
      
      private var _expiryTime:int = -1;
      
      private var _SafeStr_9192:int = 0;
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_10162:Boolean = true;
      
      private var _realRoomObject:Boolean = true;
      
      private var _SafeStr_6950:Number;
      
      public function _SafeCls_2114(param1:int, param2:int, param3:String, param4:IVector3d, param5:IVector3d, param6:int, param7:IStuffData, param8:Number = NaN, param9:int = -1, param10:int = 0, param11:int = 0, param12:String = "", param13:Boolean = true, param14:Boolean = true, param15:Number = -1)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_8605 = param2;
         _SafeStr_4778 = param3;
         _SafeStr_4725.assign(param4);
         _SafeStr_5422.assign(param5);
         _SafeStr_4597 = param6;
         _SafeStr_4556 = param7;
         _SafeStr_7590 = param8;
         _expiryTime = param9;
         _SafeStr_9192 = param10;
         _SafeStr_5889 = param11;
         _ownerName = param12;
         _SafeStr_10162 = param13;
         _realRoomObject = param14;
         _SafeStr_6950 = param15;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_4725;
      }
      
      public function get dir() : IVector3d
      {
         return _SafeStr_5422;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_4556;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_7590;
      }
      
      public function get expiryTime() : int
      {
         return _expiryTime;
      }
      
      public function get usagePolicy() : int
      {
         return _SafeStr_9192;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get synchronized() : Boolean
      {
         return _SafeStr_10162;
      }
      
      public function get realRoomObject() : Boolean
      {
         return _realRoomObject;
      }
      
      public function get sizeZ() : Number
      {
         return _SafeStr_6950;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2114 = "_-y1a"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6950 = "_-Je"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_9192 = "_-x1p"
 * @identifier _SafeStr_10162 = "_-g1"
 */
