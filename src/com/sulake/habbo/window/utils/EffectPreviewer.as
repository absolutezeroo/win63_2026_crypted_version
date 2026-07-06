package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   
   public class EffectPreviewer implements _SafeCls_67
   {
      
      private static var _SafeStr_10225:int = 2;
      
      private var _SafeStr_4649:_SafeCls_2270;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _SafeStr_5769:Boolean;
      
      public function EffectPreviewer(param1:_SafeCls_2270, param2:_SafeCls_581)
      {
         super();
         _SafeStr_4649 = param1;
         _avatarRenderManager = param2;
         roomPreviewer.updateRoomWallsAndFloorVisibility(false,false);
      }
      
      public function update(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_1793 = null;
         roomPreviewer.updateRoomWallsAndFloorVisibility(false,false);
         var _loc4_:RoomPreviewer = roomPreviewer;
         if(_loc4_.isRoomEngineReady)
         {
            _loc4_.addAvatarIntoRoom(param1,param2);
            _loc4_.updateAvatarDirectionAndLocation(_SafeStr_10225,_SafeStr_10225);
            _loc4_.updatePreviewRoomView(true);
            _loc4_.updateRoomEngine();
         }
         else
         {
            _loc3_ = _avatarRenderManager.createAvatarImage(param1,"h",null,this);
            widget.showPreview(_loc3_.getCroppedImage("full"));
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_1793 = null;
         if(!_SafeStr_5769)
         {
            _loc2_ = _avatarRenderManager.createAvatarImage(param1,"h",null,this);
            widget.showPreview(_loc2_.getCroppedImage("full"));
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         roomPreviewer.reset(true);
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function get widget() : IRoomPreviewerWidget
      {
         return _SafeStr_4649.widget as IRoomPreviewerWidget;
      }
      
      private function get roomPreviewer() : RoomPreviewer
      {
         return widget.roomPreviewer;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _SafeStr_4649.visible = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_10225 = "_-Ao"
 */
