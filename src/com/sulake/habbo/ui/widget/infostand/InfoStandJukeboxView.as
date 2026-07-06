package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSongUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandJukeboxView extends InfoStandFurniView
   {
      
      private var _SafeStr_8191:int = -1;
      
      private var _songName:String = "";
      
      private var _SafeStr_9126:String = "";
      
      public function InfoStandJukeboxView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override protected function createWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc7_:int = 0;
         var _loc5_:BitmapData = null;
         var _loc10_:BitmapDataAsset = null;
         var _loc4_:XmlAsset = _SafeStr_4549.assets.getAssetByName("jukebox_view") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         _SafeStr_4566 = _window.getListItemByName("button_list") as IItemListWindow;
         if(_SafeStr_4558 != null)
         {
            _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_4549.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_1728 = _SafeStr_4558.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         if(_SafeStr_4566 != null)
         {
            _loc7_ = 0;
            while(_loc7_ < _SafeStr_4566.numListItems)
            {
               _loc2_ = _SafeStr_4566.getListItemAt(_loc7_);
               _loc2_.addEventListener("WME_CLICK",onButtonClicked);
               _loc7_++;
            }
         }
         _SafeStr_4918 = _SafeStr_4558.findChildByTag("catalog");
         if(_SafeStr_4918 != null)
         {
            _SafeStr_4918.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_4904 = _SafeStr_4558.findChildByName("rent_button");
         if(_SafeStr_4904 != null)
         {
            _SafeStr_4904.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_4906 = _SafeStr_4558.findChildByName("extend_button");
         if(_SafeStr_4906 != null)
         {
            _SafeStr_4906.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_4885 = _SafeStr_4558.findChildByName("buyout_button");
         if(_SafeStr_4885 != null)
         {
            _SafeStr_4885.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:_SafeCls_2133 = _SafeStr_4558.findChildByName("icon_disc") as _SafeCls_2133;
         if(_loc6_ != null)
         {
            _loc10_ = _SafeStr_4549.assets.getAssetByName("jb_icon_disc") as BitmapDataAsset;
            _loc5_ = _loc10_.content as BitmapData;
            _loc6_.bitmap = _loc5_.clone();
         }
         var _loc9_:_SafeCls_2133 = _SafeStr_4558.findChildByName("icon_composer") as _SafeCls_2133;
         if(_loc9_ != null)
         {
            _loc10_ = _SafeStr_4549.assets.getAssetByName("jb_icon_composer") as BitmapDataAsset;
            _loc5_ = _loc10_.content as BitmapData;
            _loc9_.bitmap = _loc5_.clone();
         }
         var _loc8_:IRegionWindow = _SafeStr_4641.getListItemByName("owner_region") as IRegionWindow;
         if(_loc8_ != null)
         {
            _loc8_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc8_.addEventListener("WME_OVER",onOwnerRegion);
            _loc8_.addEventListener("WME_OUT",onOwnerRegion);
         }
      }
      
      private function set nowPlayingTrackName(param1:String) : void
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("trackname_container") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc2_.getChildByName("track_name_text") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param1;
         _loc3_.visible = true;
         _loc3_.height = _loc3_.textHeight + 5;
      }
      
      private function set nowPlayingAuthorName(param1:String) : void
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("creatorname_container") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc2_.getChildByName("track_creator_text") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param1;
         _loc3_.visible = true;
         _loc3_.height = _loc3_.textHeight + 5;
      }
      
      public function updateSongInfo(param1:RoomWidgetSongUpdateEvent) : void
      {
         if(param1.type == "RWSUE_PLAYING_CHANGED")
         {
            _SafeStr_8191 = param1.songId;
         }
         if(param1.songId == _SafeStr_8191)
         {
            _songName = param1.songName;
            _SafeStr_9126 = param1.songAuthor;
            updateNowPlaying(_SafeStr_8191 >= 0);
         }
      }
      
      private function updateNowPlaying(param1:Boolean) : void
      {
         var _loc2_:String = null;
         var _loc3_:ITextWindow = _SafeStr_4641.getListItemByName("now_playing_text") as ITextWindow;
         if(_loc3_ != null)
         {
            if(param1)
            {
               _loc2_ = _SafeStr_4549.localizations.getLocalization("infostand.jukebox.text.now.playing");
            }
            else
            {
               _loc2_ = _SafeStr_4549.localizations.getLocalization("infostand.jukebox.text.not.playing");
            }
            _loc3_.text = _loc2_;
         }
         if(param1)
         {
            nowPlayingTrackName = _songName;
            nowPlayingAuthorName = _SafeStr_9126;
         }
         else
         {
            nowPlayingTrackName = "";
            nowPlayingAuthorName = "";
         }
         updateWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4641 = "_-42t"
 * @identifier _SafeStr_4885 = "_-w1I"
 * @identifier _SafeStr_4904 = "_-J2n"
 * @identifier _SafeStr_4906 = "_-RN"
 * @identifier _SafeStr_4918 = "_-01N"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_9126 = "_-11r"
 */
