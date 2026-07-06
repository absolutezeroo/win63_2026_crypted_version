package com.sulake.habbo.avatar.figuredata
{
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   
   public class FigureDataView implements _SafeCls_67
   {
      
      public static const PREVIEW_AVATAR_DIRECTION:int = 4;
      
      private var _SafeStr_4549:IRoomPreviewerWidget;
      
      private var _SafeStr_4816:RoomPreviewer;
      
      private var _SafeStr_4570:FigureData;
      
      private var _figureString:String;
      
      private var _SafeStr_5769:Boolean;
      
      public function FigureDataView(param1:FigureData)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_4549 = param1.avatarEditor.view.getFigureContainer().widget as IRoomPreviewerWidget;
         _SafeStr_4816 = _SafeStr_4549.roomPreviewer;
         _SafeStr_4816.updateRoomWallsAndFloorVisibility(false,false);
      }
      
      public function update(param1:String, param2:int = 0, param3:int = 4) : void
      {
         var _loc4_:_SafeCls_1793 = null;
         _figureString = param1;
         if(_SafeStr_4816.isRoomEngineReady)
         {
            _SafeStr_4816.addAvatarIntoRoom(param1,param2);
            _SafeStr_4816.updateAvatarDirectionAndLocation(param3,param3);
            _SafeStr_4816.updatePreviewRoomView(true);
            _SafeStr_4816.updateRoomEngine();
         }
         else
         {
            _loc4_ = _SafeStr_4570.avatarEditor.manager.avatarRenderManager.createAvatarImage(param1,"h",null,this);
            _SafeStr_4549.showPreview(_loc4_.getCroppedImage("full"));
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_1793 = null;
         if(param1 == _figureString)
         {
            _loc2_ = _SafeStr_4570.avatarEditor.manager.avatarRenderManager.createAvatarImage(param1,"h",null,this);
            _SafeStr_4549.showPreview(_loc2_.getCroppedImage("full"));
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4816 = "_-Xo"
 * @identifier _SafeStr_5769 = "_-P3"
 */
