package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class TextSearchInputs
   {
      
      private var _navigator:HabboNavigator;
      
      private var _searchStr:TextFieldManager;
      
      private var _SafeStr_5470:_SafeCls_2308;
      
      public function TextSearchInputs(param1:HabboNavigator, param2:_SafeCls_1828)
      {
         var _loc4_:Array = null;
         super();
         _navigator = param1;
         var _loc3_:ITextFieldWindow = ITextFieldWindow(param2.findChildByName("search_str"));
         _searchStr = new TextFieldManager(_navigator,_loc3_,35,searchRooms,_navigator.getText("navigator.search.info"));
         Util.setProc(param2,"search_but",onSearchButtonClick);
         _SafeStr_5470 = param2.findChildByName("search_type") as _SafeCls_2308;
         (_loc4_ = []).push(_navigator.getText("${navigator.navisel.bydefault}"));
         _loc4_.push(_navigator.getText("${navigator.navisel.byowner}"));
         _loc4_.push(_navigator.getText("${navigator.navisel.byroomname}"));
         _loc4_.push(_navigator.getText("${navigator.navisel.bytag}"));
         _loc4_.push(_navigator.getText("${navigator.navisel.bygroupname}"));
         _SafeStr_5470.populate(_loc4_);
         _SafeStr_5470.selection = 0;
      }
      
      public function dispose() : void
      {
         if(_searchStr)
         {
            _searchStr.dispose();
            _searchStr = null;
         }
         _navigator = null;
      }
      
      public function setText(param1:String, param2:int) : void
      {
         _searchStr.setText(param1);
         if(_SafeStr_5470 != null)
         {
            switch(param2 - 8)
            {
               case 0:
                  _SafeStr_5470.selection = 0;
                  break;
               case 1:
                  _SafeStr_5470.selection = 3;
                  break;
               case 2:
                  _SafeStr_5470.selection = 2;
                  break;
               case 5:
                  _SafeStr_5470.selection = 4;
                  break;
               case 12:
                  _SafeStr_5470.selection = 1;
            }
         }
      }
      
      private function onSearchButtonClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         searchRooms();
      }
      
      private function searchRooms() : void
      {
         var _loc1_:String = _searchStr.getText();
         if(_loc1_ == "")
         {
            return;
         }
         if(_SafeStr_5470 != null)
         {
            switch(_SafeStr_5470.selection)
            {
               case 0:
                  _navigator.mainViewCtrl.startSearch(5,8,_loc1_);
                  break;
               case 1:
                  _navigator.mainViewCtrl.startSearch(5,20,_loc1_);
                  break;
               case 2:
                  _navigator.mainViewCtrl.startSearch(5,10,_loc1_);
                  break;
               case 3:
                  _navigator.mainViewCtrl.startSearch(5,9,_loc1_);
                  break;
               case 4:
                  _navigator.mainViewCtrl.startSearch(5,13,_loc1_);
            }
         }
         else
         {
            _navigator.mainViewCtrl.startSearch(5,8,_loc1_);
         }
         _navigator.trackNavigationDataPoint("Search","search",_loc1_);
      }
      
      public function get searchStr() : TextFieldManager
      {
         return _searchStr;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_5470 = "_-I19"
 */
