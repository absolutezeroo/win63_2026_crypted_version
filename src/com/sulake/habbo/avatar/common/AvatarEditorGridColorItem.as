package com.sulake.habbo.avatar.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class AvatarEditorGridColorItem
   {
      
      private static const SELECTED_ASSET:String = "avatar_editor_editor_clr_13x21_3";
      
      private static const UNSELECTED_ASSET:String = "avatar_editor_editor_clr_13x21_1";
      
      private static const COLORIZATION_ASSET:String = "avatar_editor_editor_clr_13x21_2";
      
      private var _SafeStr_4570:_SafeCls_2660;
      
      private var _window:_SafeCls_1828;
      
      private var _partColor:IPartColor;
      
      private var _SafeStr_7496:Boolean = false;
      
      private var _SafeStr_4558:IStaticBitmapWrapperWindow;
      
      private var _isDisabledForWearing:Boolean;
      
      public function AvatarEditorGridColorItem(param1:_SafeCls_1828, param2:_SafeCls_2660, param3:IPartColor, param4:Boolean = false)
      {
         super();
         _SafeStr_4570 = param2;
         _window = param1;
         _partColor = param3;
         _isDisabledForWearing = param4;
         _SafeStr_4558 = _window.findChildByTag("BORDER") as IStaticBitmapWrapperWindow;
         setupColor();
         updateThumbData();
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMouseOut);
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_4558.assetUri = _SafeStr_7496 ? "avatar_editor_editor_clr_13x21_3" : "avatar_editor_editor_clr_13x21_1";
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_4558.assetUri = "avatar_editor_editor_clr_13x21_3";
      }
      
      private function setupColor() : void
      {
         var _loc1_:BitmapDataAsset = _SafeStr_4570.controller.manager.windowManager.assets.getAssetByName("avatar_editor_editor_clr_13x21_2") as BitmapDataAsset;
         var _loc2_:BitmapData = _loc1_.content as BitmapData;
         var _loc3_:BitmapData = _loc2_.clone();
         var _loc4_:_SafeCls_2133 = _window.findChildByTag("COLOR_IMAGE") as _SafeCls_2133;
         _loc4_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc3_.colorTransform(_loc3_.rect,_partColor.colorTransform);
         _loc4_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
         _loc3_.dispose();
      }
      
      public function dispose() : void
      {
         _SafeStr_4570 = null;
         if(_window != null)
         {
            if(!_window.disposed)
            {
               _window.dispose();
            }
         }
         _window = null;
         _partColor = null;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_7496;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
         _SafeStr_4558.assetUri = _SafeStr_7496 ? "avatar_editor_editor_clr_13x21_3" : "avatar_editor_editor_clr_13x21_1";
      }
      
      private function updateThumbData() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         _SafeStr_4558.assetUri = "avatar_editor_editor_clr_13x21_3";
         var _loc1_:_SafeCls_1728 = _window.findChildByTag("CLUB_ICON");
         if(_partColor)
         {
            _loc1_.visible = _partColor.clubLevel > 0;
         }
         else
         {
            _loc1_.visible = false;
         }
      }
      
      public function get partColor() : IPartColor
      {
         return _partColor;
      }
      
      public function get isDisabledForWearing() : Boolean
      {
         return _isDisabledForWearing;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_7496 = "_-Sx"
 */
