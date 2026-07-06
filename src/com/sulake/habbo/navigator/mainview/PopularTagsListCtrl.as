package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_2008._SafeCls_4093;
   import com.sulake.core.window.*;
   import com.sulake.core.window.components.*;
   import com.sulake.core.window.enum.*;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.*;
   
   public class PopularTagsListCtrl implements IViewCtrl
   {
      
      private var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_1828;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_11472:int;
      
      private var _SafeStr_6391:TagRenderer;
      
      public function PopularTagsListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_6391 = new TagRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6391)
         {
            _SafeStr_6391.dispose();
            _SafeStr_6391 = null;
         }
      }
      
      public function set content(param1:_SafeCls_1828) : void
      {
         _content = param1;
         _SafeStr_4652 = _content ? IItemListWindow(_content.findChildByName("item_list")) : null;
      }
      
      public function get content() : _SafeCls_1828
      {
         return _content;
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_4093 = null;
         _SafeStr_6391.useHashTags = true;
         var _loc4_:Array = _navigator.data.popularTags.tags;
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.getListItemAt(0));
         if(_loc2_ == null)
         {
            _loc2_ = _SafeCls_1828(_navigator.getXmlWindow("grs_popular_tag_row"));
            _SafeStr_4652.addListItem(_loc2_);
         }
         Util.hideChildren(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < _navigator.data.popularTags.tags.length)
         {
            _loc1_ = _navigator.data.popularTags.tags[_loc3_];
            _SafeStr_6391.refreshTag(_loc2_,_loc3_,_loc1_.tagName);
            _loc3_++;
         }
         Util.layoutChildrenInArea(_loc2_,_loc2_.width,18,3);
         _loc2_.height = Util.getLowestPoint(_loc2_);
         _content.findChildByName("no_tags_found").visible = _loc4_.length < 1;
      }
      
      private function refreshTagName(param1:_SafeCls_1828, param2:_SafeCls_4093) : void
      {
         var _loc4_:ITextWindow = ITextWindow(param1.findChildByName("txt"));
         if(param2 == null)
         {
            return;
         }
         _loc4_.visible = true;
         _loc4_.text = param2.tagName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4093 = "_-Lr"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_6391 = "_-U2h"
 * @identifier _SafeStr_11472 = "_-k11"
 */
