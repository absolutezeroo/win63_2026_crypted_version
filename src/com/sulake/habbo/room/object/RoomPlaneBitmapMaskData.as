package com.sulake.habbo.room.object
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomPlaneBitmapMaskData
   {
      
      public static const MASK_CATEGORY_WINDOW:String = "window";
      
      public static const MASK_CATEGORY_HOLE:String = "hole";
      
      private var _SafeStr_4725:Vector3d = null;
      
      private var _SafeStr_4778:String = null;
      
      private var _SafeStr_4689:String = null;
      
      public function RoomPlaneBitmapMaskData(param1:String, param2:IVector3d, param3:String)
      {
         super();
         this.type = param1;
         this.loc = param2;
         this.category = param3;
      }
      
      public function get loc() : IVector3d
      {
         return _SafeStr_4725;
      }
      
      public function set loc(param1:IVector3d) : void
      {
         if(_SafeStr_4725 == null)
         {
            _SafeStr_4725 = new Vector3d();
         }
         _SafeStr_4725.assign(param1);
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_4778 = param1;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
      
      public function set category(param1:String) : void
      {
         _SafeStr_4689 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4725 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
