package com.sulake.habbo.room.object.visualization.avatar
{
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.avatar._SafeCls_1792;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   
   public class AvatarVisualizationData implements IRoomObjectVisualizationData
   {
      
      private var _avatarRenderer:_SafeCls_581 = null;
      
      public function AvatarVisualizationData()
      {
         super();
      }
      
      public function get avatarRenderer() : _SafeCls_581
      {
         return _avatarRenderer;
      }
      
      public function set avatarRenderer(param1:_SafeCls_581) : void
      {
         _avatarRenderer = param1;
      }
      
      public function initialize(param1:XML) : Boolean
      {
         return true;
      }
      
      public function dispose() : void
      {
         _avatarRenderer = null;
      }
      
      public function getAvatar(param1:String, param2:Number, param3:String = null, param4:_SafeCls_67 = null, param5:_SafeCls_1792 = null, param6:Boolean = false) : _SafeCls_1793
      {
         var _loc8_:_SafeCls_1793 = null;
         var _loc7_:String = null;
         if(_avatarRenderer != null)
         {
            _loc7_ = param2 > 48 ? "h" : "h_50";
            if(param6)
            {
               _loc8_ = _avatarRenderer.createBlockedAvatarImage(param1,_loc7_);
            }
            else
            {
               _loc8_ = _avatarRenderer.createAvatarImage(param1,_loc7_,param3,param4,param5);
            }
            return _loc8_;
         }
         return null;
      }
      
      public function getLayerCount(param1:String) : Number
      {
         return 0;
      }
      
      public function getAvatarRendererAsset(param1:String) : _SafeCls_1742
      {
         if(_avatarRenderer == null)
         {
            return null;
         }
         return _avatarRenderer.assets.getAssetByName(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1792 = "_-o1w"
 * @identifier _SafeCls_1793 = "_-H2u"
 */
