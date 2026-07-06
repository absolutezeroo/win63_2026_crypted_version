package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.sound.ISongInfo;
   import flash.geom.ColorTransform;
   
   public class PlayListEditorItemListView
   {
      
      private var _SafeStr_6111:IItemListWindow;
      
      private var _items:Array;
      
      private var _SafeStr_4549:PlayListEditorWidget;
      
      private var _SafeStr_4690:PlayListEditorItem;
      
      private var _SafeStr_5899:int = -1;
      
      private var _SafeStr_6838:int = -1;
      
      public function PlayListEditorItemListView(param1:PlayListEditorWidget, param2:IItemListWindow)
      {
         super();
         _SafeStr_6111 = param2;
         _SafeStr_4549 = param1;
         _SafeStr_4690 = null;
      }
      
      public function get selectedItemIndex() : int
      {
         return _SafeStr_5899;
      }
      
      public function destroy() : void
      {
         if(_SafeStr_6111 == null)
         {
            return;
         }
         _SafeStr_6111.destroyListItems();
      }
      
      public function refresh(param1:Array, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc7_:String = null;
         var _loc5_:ColorTransform = null;
         var _loc4_:PlayListEditorItem = null;
         if(_SafeStr_6111 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6838 = -1;
         _items = [];
         _SafeStr_6111.destroyListItems();
         for each(var _loc6_ in param1)
         {
            _loc3_ = _loc6_.name;
            _loc7_ = _loc6_.creator;
            _loc5_ = _SafeStr_4549.getDiskColorTransformFromSongData(_loc6_.songData);
            _loc4_ = new PlayListEditorItem(_SafeStr_4549,_loc3_,_loc7_,_loc5_);
            _loc4_.window.procedure = itemEventProc;
            _loc4_.removeButton.procedure = itemEventProc;
            _SafeStr_6111.addListItem(_loc4_.window);
            _items.push(_loc4_);
         }
         setItemIndexPlaying(param2);
      }
      
      public function setItemIndexPlaying(param1:int) : void
      {
         var _loc2_:PlayListEditorItem = null;
         if(_items == null)
         {
            return;
         }
         if(param1 < 0)
         {
            for each(var _loc3_ in _items)
            {
               _loc3_.setIconState("PLEI_ICON_STATE_NORMAL");
            }
            return;
         }
         if(param1 >= _items.length)
         {
            return;
         }
         if(_SafeStr_6838 >= 0 && _SafeStr_6838 < _items.length)
         {
            _loc2_ = _items[_SafeStr_6838] as PlayListEditorItem;
            _loc2_.setIconState("PLEI_ICON_STATE_NORMAL");
         }
         _loc2_ = _items[param1] as PlayListEditorItem;
         _loc2_.setIconState("PLEI_ICON_STATE_PLAYING");
         _SafeStr_6838 = param1;
      }
      
      public function deselectAny() : void
      {
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.deselect();
            _SafeStr_4690 = null;
            _SafeStr_5899 = -1;
         }
      }
      
      private function itemEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = param1.type == "WME_DOUBLE_CLICK";
         if(param1.type == "WME_CLICK" || _loc3_)
         {
            if(param2.name == "button_remove_from_playlist" || _loc3_)
            {
               if(_SafeStr_4690 != null)
               {
                  _SafeStr_4690.deselect();
               }
               if(_SafeStr_5899 > -1)
               {
                  _SafeStr_4549.sendRemoveFromPlayListMessage(_SafeStr_5899);
               }
               _SafeStr_4690 = null;
               _SafeStr_5899 = -1;
            }
            else
            {
               if(_SafeStr_4690 != null)
               {
                  _SafeStr_4690.deselect();
               }
               _loc4_ = _SafeStr_6111.getListItemIndex(param1.window);
               if(_loc4_ != -1)
               {
                  _SafeStr_5899 = _loc4_;
                  _SafeStr_4690 = _items[_loc4_];
                  _SafeStr_4690.select();
                  if(param2.name == "button_remove_from_playlist")
                  {
                     _SafeStr_4549.sendRemoveFromPlayListMessage(_loc4_);
                  }
                  if(_SafeStr_4549.mainWindowHandler != null)
                  {
                     _SafeStr_4549.mainWindowHandler.musicInventoryView.deselectAny();
                  }
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_5899 = "_-A2Y"
 * @identifier _SafeStr_6111 = "_-GH"
 * @identifier _SafeStr_6838 = "_-y10"
 */
