package com.sulake.habbo.ui.widget.chatinput.styleselector
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputView;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ChatStyleGridView implements _SafeCls_47
   {
      
      private static const SCREEN_LEFT_BORDER:int = 92;
      
      private static const CHAT_BAR_POPUP_OFFSET:int = 55;
      
      private var _window:_SafeCls_2254;
      
      private var _SafeStr_4695:RoomChatInputView;
      
      public function ChatStyleGridView(param1:RoomChatInputView)
      {
         super();
         _SafeStr_4695 = param1;
         var _loc2_:_SafeCls_76 = param1.widget.assets;
         var _loc3_:XmlAsset = _loc2_.getAssetByName("styleselector_menu_new_xml") as XmlAsset;
         _window = _loc3_ == null || _loc3_.content == null ? null : _SafeCls_2254(param1.widget.windowManager.buildFromXML(_loc3_.content as XML));
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
         }
         _window = null;
         _SafeStr_4695 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get grid() : IItemGridWindow
      {
         if(_window == null)
         {
            return null;
         }
         return IItemGridWindow(_window.findChildByName("itemgrid"));
      }
      
      public function get fontSizeList() : IItemListWindow
      {
         if(_window == null)
         {
            return null;
         }
         return IItemListWindow(_window.findChildByName("font_size_list"));
      }
      
      public function get window() : _SafeCls_2254
      {
         return _window;
      }
      
      public function alignToSelector(param1:_SafeCls_1828) : void
      {
         var _loc2_:int = 0;
         if(_window == null || param1 == null || _window.parent == null)
         {
            return;
         }
         var _loc4_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc4_);
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_window.parent);
         _loc3_.x = _loc4_.right - _window.width;
         _loc3_.y = _loc4_.bottom - _window.height;
         var _loc5_:Point = new Point();
         _loc3_.getGlobalPosition(_loc5_);
         if(_loc5_.x < 92)
         {
            _loc2_ = 92 - _loc5_.x;
            _loc3_.x += _loc2_;
         }
         _loc3_.x = _loc4_.x;
         _loc3_.y = _loc4_.bottom - 55 - _window.height;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4695 = "_-Ba"
 */
