package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_2185;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class DetailsWindowCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6738:GroupDetailsCtrl;
      
      private var _groupId:int;
      
      public function DetailsWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_6738 = new GroupDetailsCtrl(param1,true);
      }
      
      public function dispose() : void
      {
         _SafeStr_4571 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6738)
         {
            _SafeStr_6738.dispose();
            _SafeStr_6738 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      public function isDisplayingGroup(param1:int) : Boolean
      {
         return _window != null && Boolean(_window.visible) && param1 == _groupId;
      }
      
      public function onGroupDetails(param1:_SafeCls_2185) : void
      {
         if(_window != null && Boolean(_window.visible) && param1.groupId == _groupId || param1.openDetails)
         {
            _groupId = param1.groupId;
            prepareWindow();
            _SafeStr_6738.onGroupDetails(_SafeCls_1828(_window.findChildByName("group_cont")),param1);
            if(param1.openDetails)
            {
               _window.visible = true;
               _window.activate();
            }
         }
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_SafeStr_4571.getXmlWindow("group_info_window"));
         _window.findChildByTag("close").procedure = onClose;
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _groupId = 0;
            _window.visible = false;
         }
      }
      
      public function onGroupDeactivated(param1:int) : void
      {
         if(_groupId == param1)
         {
            close();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_6738 = "_-SW"
 */
