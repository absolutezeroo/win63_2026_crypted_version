package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.utils._SafeCls_1989;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.window.widgets._SafeCls_3710;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class VariableHolderPreviewer implements _SafeCls_1739, _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6491:Number;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4593:WiredMenuController;
      
      private var _SafeStr_6493:int = 0;
      
      private var _SafeStr_7536:int = -1;
      
      public function VariableHolderPreviewer(param1:_SafeCls_1828, param2:WiredMenuController)
      {
         super();
         _container = param1;
         _SafeStr_4593 = param2;
         clearPreviewer();
      }
      
      public static function centerContainer(param1:_SafeCls_1728) : void
      {
         param1.x = param1.parent.width / 2 - param1.width / 2;
         param1.y = param1.parent.height / 2 - param1.height / 2;
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_6493 = 0;
         _SafeStr_7536 = -1;
         previewFurniInstructionText.visible = false;
         previewUserInstructionText.visible = false;
         previewAvatarWidget.visible = false;
         previewPetWidget.visible = false;
         previewImageBitmap.visible = false;
         previewGlobalPlaceholder.visible = false;
      }
      
      public function setFurniInstructions() : void
      {
         clearPreviewer();
         previewFurniInstructionText.visible = true;
      }
      
      public function setUserInstructions() : void
      {
         clearPreviewer();
         previewUserInstructionText.visible = true;
      }
      
      public function setPreviewByUserIndex(param1:int) : void
      {
         var _loc4_:_SafeCls_3710 = null;
         var _loc3_:_SafeCls_2592 = null;
         if(param1 == _SafeStr_7536)
         {
            return;
         }
         clearPreviewer();
         var _loc2_:_SafeCls_1826 = _SafeStr_4593.roomEvents.roomSession.userDataManager.getUserDataByIndex(param1);
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_.type - 1)
         {
            case 0:
            case 2:
            case 3:
               previewAvatarWidget.visible = true;
               _loc3_ = previewAvatarWidget.widget as _SafeCls_2592;
               _loc3_.figure = _loc2_.figure;
               centerContainer(previewAvatarWidget);
               break;
            case 1:
               previewPetWidget.visible = true;
               _loc4_ = previewPetWidget.widget as _SafeCls_3710;
               _loc4_.figure = _loc2_.figure;
               centerContainer(previewPetWidget);
         }
         _SafeStr_7536 = param1;
      }
      
      public function setFurniByObjectId(param1:int) : void
      {
         var _loc4_:int = 0;
         if(param1 == _SafeStr_6493 || -param1 == _SafeStr_6493)
         {
            return;
         }
         clearPreviewer();
         if(param1 >= 0)
         {
            _loc4_ = 10;
         }
         else
         {
            param1 = -param1;
            _loc4_ = 20;
         }
         var _loc3_:IRoomEngine = _SafeStr_4593.roomEngine;
         var _loc2_:_SafeCls_2163 = _loc3_.getRoomObjectImage(_loc3_.activeRoomId,param1,_loc4_,new Vector3d(180),64,null);
         if(_loc2_.data != null)
         {
            previewImageBitmap.bitmap = _loc2_.data.clone();
            if(_loc2_.data.width >= _container.width - 6 || _loc2_.data.height > _container.height - 6)
            {
               (previewImageBitmap as _SafeCls_1989).zoomX = 0.5;
               (previewImageBitmap as _SafeCls_1989).zoomY = 0.5;
            }
            else
            {
               (previewImageBitmap as _SafeCls_1989).zoomX = 1;
               (previewImageBitmap as _SafeCls_1989).zoomY = 1;
            }
            previewImageBitmap.visible = true;
            centerContainer(previewImageBitmap);
         }
         _SafeStr_6493 = param1;
      }
      
      public function setGlobalPlaceholder() : void
      {
         clearPreviewer();
         previewGlobalPlaceholder.visible = true;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_6491 = -1;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get previewFurniInstructionText() : ITextWindow
      {
         return _container.findChildByName("preview_instruction_furni") as ITextWindow;
      }
      
      private function get previewUserInstructionText() : ITextWindow
      {
         return _container.findChildByName("preview_instruction_user") as ITextWindow;
      }
      
      private function get previewAvatarWidget() : _SafeCls_2270
      {
         return _container.findChildByName("preview_avatar") as _SafeCls_2270;
      }
      
      private function get previewPetWidget() : _SafeCls_2270
      {
         return _container.findChildByName("preview_pet") as _SafeCls_2270;
      }
      
      private function get previewImageBitmap() : _SafeCls_2133
      {
         return _container.findChildByName("preview_image_bitmap") as _SafeCls_2133;
      }
      
      private function get previewGlobalPlaceholder() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("global_placeholder") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_3710 = "_-M17"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6491 = "_-T2v"
 * @identifier _SafeStr_6493 = "_-6B"
 * @identifier _SafeStr_7536 = "_-gQ"
 */
