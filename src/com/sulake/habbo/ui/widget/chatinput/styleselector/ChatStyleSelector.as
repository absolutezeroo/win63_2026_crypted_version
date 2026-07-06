package com.sulake.habbo.ui.widget.chatinput.styleselector
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.freeflowchat.style._SafeCls_1775;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputView;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class ChatStyleSelector implements _SafeCls_47
   {
      
      private static const GRID_SPACING:int = 1;
      
      public static const MAX_GRID_COLUMNS:int = 6;
      
      public static const _SafeStr_10793:int = 4;
      
      private static const FONT_SIZE_SMALL:int = 0;
      
      private static const FONT_SIZE_MEDIUM:int = 1;
      
      private static const FONT_SIZE_LARGE:int = 2;
      
      private static const FONT_SIZE_XL:int = 3;
      
      private static const FONT_SIZE_XXL:int = 4;
      
      private static var _selected:ChatStyleGridEntry = null;
      
      private static var _styleRequiresUpdate:Boolean = false;
      
      private static var _SafeStr_6092:int = 0;
      
      private static const FONT_SIZE_LABELS:Array = ["S","M","L","XL","XXL"];
      
      private var _SafeStr_4695:RoomChatInputView;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4604:ChatStyleGridView;
      
      private var _entries:Vector.<ChatStyleGridEntry> = new Vector.<ChatStyleGridEntry>();
      
      private var _SafeStr_6006:_SafeCls_1728;
      
      private var _SafeStr_6879:_SafeCls_1728;
      
      private var _SafeStr_5163:Shape;
      
      public function ChatStyleSelector(param1:RoomChatInputView, param2:_SafeCls_1828, param3:ISessionDataManager)
      {
         super();
         _SafeStr_4695 = param1;
         _SafeStr_4604 = new ChatStyleGridView(_SafeStr_4695);
         _SafeStr_6006 = buildTemplateWindow("chatinput_chatstyle_template_xml");
         _SafeStr_6879 = buildTemplateWindow("chatinput_chatfontsize_template_xml");
         _container = param2;
         if(_container != null)
         {
            _container.procedure = windowProc;
         }
         if(_SafeStr_4604 != null && _SafeStr_4604.window != null && _SafeStr_4695.chatStyleMenuContainer != null)
         {
            _SafeStr_4695.chatStyleMenuContainer.addChild(_SafeStr_4604.window);
            _SafeStr_4604.window.x = 0;
            _SafeStr_4604.window.y = 0;
         }
         _SafeStr_4695.chatStyleMenuContainer.visible = false;
         createFontSizeOptions();
      }
      
      private static function isWindowInTree(param1:_SafeCls_1728, param2:_SafeCls_1728) : Boolean
      {
         while(param1 != null)
         {
            if(param1 == param2)
            {
               return true;
            }
            param1 = param1.parent;
         }
         return false;
      }
      
      public function dispose() : void
      {
         while(_entries.length > 1)
         {
            _entries.pop();
         }
         _entries = null;
         if(_container != null)
         {
            _container.procedure = null;
         }
         if(_SafeStr_4604 != null)
         {
            _SafeStr_4604.dispose();
         }
         _SafeStr_4604 = null;
         _container = null;
         _SafeStr_6879 = null;
         if(_SafeStr_5163 && _SafeStr_5163.parent)
         {
            _SafeStr_5163.parent.removeChild(_SafeStr_5163);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4604 == null;
      }
      
      public function get chatInputView() : RoomChatInputView
      {
         return _SafeStr_4695;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_4695 != null && _SafeStr_4695.chatStyleMenuContainer != null && Boolean(_SafeStr_4695.chatStyleMenuContainer.visible);
      }
      
      public function hide() : void
      {
         if(_SafeStr_4695 != null && _SafeStr_4695.chatStyleMenuContainer != null)
         {
            _SafeStr_4695.chatStyleMenuContainer.visible = false;
         }
         if(_SafeStr_4604 != null && _SafeStr_4604.window != null)
         {
            _SafeStr_4604.window.visible = false;
         }
      }
      
      public function containsWindow(param1:_SafeCls_1728) : Boolean
      {
         return isWindowInTree(param1,_container) || _SafeStr_4695 != null && isWindowInTree(param1,_SafeStr_4695.chatStyleMenuContainer) || _SafeStr_4604 != null && isWindowInTree(param1,_SafeStr_4604.window);
      }
      
      public function addItem(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_4604 == null || _SafeStr_4604.grid == null || _SafeStr_6006 == null)
         {
            return;
         }
         _entries.push(new ChatStyleGridEntry(param1,param2));
         var _loc3_:_SafeCls_1828 = getGridItemWindowWrapper(param2);
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_4604.grid.addGridItem(_loc3_);
         _loc3_.findChildByName("background_color").visible = false;
      }
      
      public function clear() : void
      {
         _entries.splice(0,_entries.length);
         if(_SafeStr_4604 != null && _SafeStr_4604.grid != null)
         {
            _SafeStr_4604.grid.removeGridItems();
         }
      }
      
      public function get selectedStyleId() : int
      {
         if(_styleRequiresUpdate && selected)
         {
            _styleRequiresUpdate = false;
            return selected.id;
         }
         return -1;
      }
      
      public function get selectedStyleBitmap() : BitmapData
      {
         if(selected)
         {
            return selected.bitmap;
         }
         return null;
      }
      
      public function initSelection() : void
      {
         if(_entries.length == 0)
         {
            _styleRequiresUpdate = false;
            return;
         }
         selected = selected;
         _styleRequiresUpdate = false;
      }
      
      public function initFontSizeSelection(param1:int) : void
      {
         _SafeStr_6092 = clampFontSize(param1);
         updateFontSizeSelectionHighlight();
      }
      
      public function set gridColumns(param1:int) : void
      {
         if(_SafeStr_6006 == null || _SafeStr_4604 == null || _SafeStr_4604.grid == null)
         {
            return;
         }
         var _loc2_:int = (param1 - 1) * (_SafeStr_6006.width + 1) + _SafeStr_6006.width;
         if(param1 > 1)
         {
            _SafeStr_4604.grid.width = _loc2_;
         }
         else
         {
            _SafeStr_4604.grid.width = _SafeStr_6006.width + 16;
         }
      }
      
      private function set selected(param1:ChatStyleGridEntry) : void
      {
         if(param1 == null)
         {
            return;
         }
         _selected = param1;
         _styleRequiresUpdate = true;
         var _loc4_:_SafeCls_1775 = _SafeStr_4695.widget.roomUi.chatStyleLibrary.getStyle(param1.id);
         if(_SafeStr_4695.window.findChildByName("chat_bg_preview") == null)
         {
            return;
         }
         var _loc2_:Sprite = _loc4_.getNewBackgroundSprite(16777215);
         var _loc3_:_SafeCls_1729 = _SafeCls_1729(_SafeStr_4695.window.findChildByName("chat_bg_preview"));
         _loc2_.width = _loc3_.width + _loc4_.overlap.width;
         _loc2_.height = _loc3_.height + _loc4_.overlap.y + _loc4_.overlap.height;
         _loc2_.y -= _loc4_.overlap.y;
         if(!_SafeStr_5163)
         {
            _SafeStr_5163 = new Shape();
         }
         else
         {
            _SafeStr_5163.graphics.clear();
         }
         _SafeStr_5163.graphics.beginFill(16711680);
         _SafeStr_5163.graphics.drawRect(0,0,_loc2_.width - 28,_loc2_.height);
         _loc3_.setDisplayObject(_loc2_);
         if(_loc2_.parent)
         {
            _loc2_.parent.addChild(_SafeStr_5163);
            _SafeStr_5163.x = _loc2_.x + 28;
            _SafeStr_5163.y = _loc2_.y;
            _loc2_.mask = _SafeStr_5163;
         }
         _SafeStr_4695.setInputFieldColor(_loc4_.textFormat.color as uint);
      }
      
      private function get selected() : ChatStyleGridEntry
      {
         if(_selected == null && _entries.length > 0)
         {
            _selected = _entries[_entries.length - 1];
         }
         return _selected;
      }
      
      private function getGridItemWindowWrapper(param1:BitmapData) : _SafeCls_1828
      {
         if(_SafeStr_6006 == null)
         {
            return null;
         }
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_6006.clone());
         var _loc3_:_SafeCls_2133 = _SafeCls_2133(_loc2_.findChildByName("bubble_preview"));
         _loc3_.bitmap = param1;
         _loc3_.center();
         _loc2_.procedure = gridItemWindowProc;
         return _loc2_;
      }
      
      private function createFontSizeOptions() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_4604 == null || _SafeStr_4604.fontSizeList == null || _SafeStr_6879 == null)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < FONT_SIZE_LABELS.length)
         {
            _SafeStr_4604.fontSizeList.addListItem(getFontSizeItemWindowWrapper(FONT_SIZE_LABELS[_loc1_],_loc1_));
            _loc1_++;
         }
         updateFontSizeSelectionHighlight();
      }
      
      private function getFontSizeItemWindowWrapper(param1:String, param2:int) : _SafeCls_1828
      {
         if(_SafeStr_6879 == null)
         {
            return null;
         }
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_6879.clone());
         _loc3_.id = param2;
         ITextWindow(_loc3_.findChildByName("label")).caption = param1;
         _loc3_.procedure = fontSizeItemWindowProc;
         return _loc3_;
      }
      
      public function alignMenuToSelector() : void
      {
         if(_SafeStr_4604 != null && _SafeStr_4604.window != null && Boolean(_SafeStr_4604.window.visible))
         {
            _SafeStr_4604.alignToSelector(_container);
         }
      }
      
      private function buildTemplateWindow(param1:String) : _SafeCls_1728
      {
         var _loc2_:XmlAsset = _SafeStr_4695.widget.assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null || _loc2_.content == null)
         {
            return null;
         }
         return _SafeStr_4695.widget.windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function windowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Boolean = false;
         if(param1.type == "WME_CLICK_AWAY")
         {
            hideIfClickAway(param1.related);
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6092 = clampFontSize(_SafeStr_4695.widget.handler.container.freeFlowChat.chatFontSizeMode);
            updateFontSizeSelectionHighlight();
            _loc3_ = !_SafeStr_4695.chatStyleMenuContainer.visible;
            _SafeStr_4695.chatStyleMenuContainer.visible = _loc3_;
            _SafeStr_4604.window.visible = _loc3_;
            if(_loc3_)
            {
               _SafeStr_4695.hideHabbiconSelector();
            }
            alignMenuToSelector();
         }
      }
      
      private function gridItemWindowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_CLICK_AWAY")
         {
            hideIfClickAway(param1.related);
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_4604.grid.getGridItemIndex(param2);
            showBackgroundOnlyForItem(param2);
            selected = _entries[_loc3_];
         }
         if(param1.type == "WME_OVER")
         {
            _SafeCls_1828(param2).findChildByName("background_color").color = 4291875024;
         }
         if(param1.type == "WME_OUT")
         {
            _SafeCls_1828(param2).findChildByName("background_color").color = 4294967295;
         }
      }
      
      private function fontSizeItemWindowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK_AWAY")
         {
            hideIfClickAway(param1.related);
            return;
         }
         var _loc3_:_SafeCls_1828 = resolveFontSizeItem(param2);
         if(_loc3_ == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6092 = clampFontSize(_loc3_.id);
            _SafeStr_4695.widget.handler.container.freeFlowChat.chatFontSizeMode = _SafeStr_6092;
            updateFontSizeSelectionHighlight();
         }
         if(param1.type == "WME_OVER")
         {
            _loc3_.findChildByName("background_color").color = 4291875024;
         }
         if(param1.type == "WME_OUT")
         {
            _loc3_.findChildByName("background_color").color = 4294967295;
         }
      }
      
      private function hideIfClickAway(param1:_SafeCls_1728) : void
      {
         if(visible && !containsWindow(param1))
         {
            hide();
         }
      }
      
      private function showBackgroundOnlyForItem(param1:_SafeCls_1728) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_4604.grid.numGridItems)
         {
            _SafeCls_1828(_SafeStr_4604.grid.getGridItemAt(_loc2_)).findChildByName("background_color").visible = false;
            _loc2_++;
         }
         _SafeCls_1828(param1).findChildByName("background_color").visible = true;
      }
      
      private function updateFontSizeSelectionHighlight() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1828 = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_4604.fontSizeList.numListItems)
         {
            _loc1_ = _SafeCls_1828(_SafeStr_4604.fontSizeList.getListItemAt(_loc2_));
            _loc1_.findChildByName("background_color").visible = _loc1_.id == _SafeStr_6092;
            (_loc1_.findChildByName("label") as ITextWindow).textColor = _loc1_.id == _SafeStr_6092 ? 3355443 : 10066329;
            _loc2_++;
         }
      }
      
      private function resolveFontSizeItem(param1:_SafeCls_1728) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1728 = param1;
         while(_loc2_ != null && _loc2_.parent != null && _loc2_.parent.parent != _SafeStr_4604.fontSizeList)
         {
            _loc2_ = _loc2_.parent;
         }
         return _loc2_ as _SafeCls_1828;
      }
      
      private function clampFontSize(param1:int) : int
      {
         if(param1 < 0)
         {
            return 0;
         }
         if(param1 > 4)
         {
            return 4;
         }
         return param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1775 = "_-c16"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4604 = "_-T2e"
 * @identifier _SafeStr_4695 = "_-Ba"
 * @identifier _SafeStr_5163 = "_-H2T"
 * @identifier _SafeStr_6006 = "_-Q22"
 * @identifier _SafeStr_6092 = "_-n1L"
 * @identifier _SafeStr_6879 = "_-Y1a"
 * @identifier _SafeStr_10793 = "_-Ej"
 */
