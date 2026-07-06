package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   
   public class MusicInventoryGridItem
   {
      
      public static const _SafeStr_11566:int = 0;
      
      public static const _SafeStr_10552:int = 1;
      
      public static const BUTTON_STATE_DOWNLOAD:int = 2;
      
      private static const BG_COLOR_SELECTED:uint = 14612159;
      
      private static const BG_COLOR_UNSELECTED:uint = 15856113;
      
      private var _SafeStr_4549:PlayListEditorWidget;
      
      private var _window:_SafeCls_1828 = null;
      
      private var _SafeStr_8999:int;
      
      private var _SafeStr_8191:int;
      
      private var _SafeStr_10029:_SafeCls_2168 = null;
      
      private var _SafeStr_10086:int;
      
      public function MusicInventoryGridItem(param1:PlayListEditorWidget, param2:int, param3:int, param4:String, param5:ColorTransform)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_8999 = param2;
         _SafeStr_8191 = param3;
         createWindow();
         deselect();
         if(param4 != null && param5 != null)
         {
            trackName = param4;
            diskColor = param5;
         }
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window as _SafeCls_1728;
      }
      
      public function get diskId() : int
      {
         return _SafeStr_8999;
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get toPlayListButton() : _SafeCls_2168
      {
         return _SafeStr_10029;
      }
      
      public function get playButtonState() : int
      {
         return _SafeStr_10086;
      }
      
      public function update(param1:int, param2:String, param3:ColorTransform) : void
      {
         if(param1 == _SafeStr_8191)
         {
            trackName = param2;
            diskColor = param3;
         }
      }
      
      public function destroy() : void
      {
         if(_window)
         {
            _window.destroy();
         }
      }
      
      private function createWindow() : void
      {
         var _loc3_:BitmapDataAsset = null;
         if(_SafeStr_4549 == null)
         {
            return;
         }
         var _loc2_:XmlAsset = _SafeStr_4549.assets.getAssetByName("playlisteditor_music_inventory_item") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc1_:_SafeCls_1828 = _window.getChildByName("action_buttons") as _SafeCls_1828;
         if(_loc1_ != null)
         {
            _SafeStr_10029 = _loc1_.getChildByName("button_to_playlist") as _SafeCls_2168;
         }
         assignAssetByNameToElement("title_fader",_window.getChildByName("title_fader_bitmap") as _SafeCls_2133);
         _loc3_ = _SafeStr_4549.assets.getAssetByName("icon_arrow") as BitmapDataAsset;
         if(_loc3_ != null)
         {
            if(_loc3_.content != null)
            {
               this.buttonToPlaylistBitmap = _loc3_.content as BitmapData;
            }
         }
         this.playButtonState = 0;
      }
      
      public function select() : void
      {
         var _loc2_:_SafeCls_2254 = _window.getChildByName("background") as _SafeCls_2254;
         if(_loc2_ != null)
         {
            _loc2_.color = 14612159;
         }
         var _loc3_:_SafeCls_1828 = _window.getChildByName("action_buttons") as _SafeCls_1828;
         if(_loc3_ != null)
         {
            _loc3_.visible = true;
         }
         var _loc1_:_SafeCls_2254 = _window.getChildByName("selected") as _SafeCls_2254;
         if(_loc1_ != null)
         {
            _loc1_.visible = true;
         }
      }
      
      public function deselect() : void
      {
         var _loc2_:_SafeCls_2254 = _window.getChildByName("background") as _SafeCls_2254;
         if(_loc2_ != null)
         {
            _loc2_.color = 15856113;
         }
         var _loc3_:_SafeCls_1828 = _window.getChildByName("action_buttons") as _SafeCls_1828;
         if(_loc3_ != null)
         {
            _loc3_.visible = false;
         }
         var _loc1_:_SafeCls_2254 = _window.getChildByName("selected") as _SafeCls_2254;
         if(_loc1_ != null)
         {
            _loc1_.visible = false;
         }
      }
      
      public function set diskColor(param1:ColorTransform) : void
      {
         var _loc2_:BitmapData = null;
         var _loc4_:BitmapData = null;
         var _loc3_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName("icon_cd_big") as BitmapDataAsset;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.content != null)
         {
            _loc2_ = _loc3_.content as BitmapData;
            _loc4_ = _loc2_.clone();
            if(_loc4_ != null)
            {
               _loc4_.colorTransform(_loc2_.rect,param1);
               this.diskIconBitmap = _loc4_;
            }
         }
      }
      
      public function set playButtonState(param1:int) : void
      {
         var _loc2_:BitmapDataAsset = null;
         if(param1 == 0)
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("icon_play") as BitmapDataAsset;
         }
         else if(param1 == 1)
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("icon_pause") as BitmapDataAsset;
         }
         else if(param1 == 2)
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("icon_download") as BitmapDataAsset;
         }
         if(_loc2_ != null)
         {
            if(_loc2_.content != null)
            {
               this.buttonPlayPauseBitmap = _loc2_.content as BitmapData;
            }
         }
         _SafeStr_10086 = param1;
      }
      
      public function set trackName(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.getChildByName("song_title_text") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.text = param1;
         }
      }
      
      private function set diskIconBitmap(param1:BitmapData) : void
      {
         var _loc2_:_SafeCls_2133 = _window.getChildByName("disk_image") as _SafeCls_2133;
         if(_loc2_ != null)
         {
            _loc2_.bitmap = param1;
         }
      }
      
      private function set buttonToPlaylistBitmap(param1:BitmapData) : void
      {
         assignBitmapDataToButton("button_to_playlist","image_button_to_playlist",param1);
      }
      
      private function set buttonPlayPauseBitmap(param1:BitmapData) : void
      {
         assignBitmapDataToButton("button_play_pause","image_button_play_pause",param1);
      }
      
      private function assignBitmapDataToButton(param1:String, param2:String, param3:BitmapData) : void
      {
         if(param3 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _window.getChildByName("action_buttons") as _SafeCls_1828;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_ = _loc4_.getChildByName(param1) as _SafeCls_1828;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_2133 = _loc4_.getChildByName(param2) as _SafeCls_2133;
         if(_loc5_ != null)
         {
            _loc5_.bitmap = param3.clone();
            _loc5_.width = param3.width;
            _loc5_.height = param3.height;
         }
      }
      
      private function assignAssetByNameToElement(param1:String, param2:_SafeCls_2133) : void
      {
         var _loc3_:BitmapData = null;
         var _loc4_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc4_ != null)
         {
            if(param2 != null && _loc4_.content != null)
            {
               _loc3_ = _loc4_.content as BitmapData;
               param2.bitmap = _loc3_.clone();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8999 = "_-h1f"
 * @identifier _SafeStr_10029 = "_-Ks"
 * @identifier _SafeStr_10086 = "_-O2b"
 * @identifier _SafeStr_10552 = "_-I2g"
 * @identifier _SafeStr_11566 = "_-dd"
 */
