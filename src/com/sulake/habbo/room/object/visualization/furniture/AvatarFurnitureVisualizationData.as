package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.avatar._SafeCls_1792;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualizationData;
   
   public class AvatarFurnitureVisualizationData extends FurnitureVisualizationData
   {
      
      private var _SafeStr_6514:AvatarVisualizationData;
      
      public function AvatarFurnitureVisualizationData()
      {
         super();
         _SafeStr_6514 = new AvatarVisualizationData();
      }
      
      public function set avatarRenderer(param1:_SafeCls_581) : void
      {
         _SafeStr_6514.avatarRenderer = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6514.dispose();
         _SafeStr_6514 = null;
      }
      
      public function getAvatar(param1:String, param2:Number, param3:String = null, param4:_SafeCls_67 = null, param5:_SafeCls_1792 = null) : _SafeCls_1793
      {
         return _SafeStr_6514.getAvatar(param1,param2,param3,param4,param5);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1792 = "_-o1w"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeStr_6514 = "_-UE"
 */
