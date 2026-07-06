package com.sulake.habbo.groups
{
   import _SafePkg_1789._SafeCls_1949;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class GroupCreatedWindowCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_2110;
      
      private var _groupId:int;
      
      public function GroupCreatedWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4571 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      public function show(param1:int) : void
      {
         _groupId = param1;
         prepareWindow();
         _window.visible = true;
         _window.activate();
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_SafeStr_4571.getXmlWindow("group_created_window"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("ok_button").procedure = onClose;
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
            _SafeStr_4571.send(new _SafeCls_1949(_groupId,false));
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4571 = "_-81s"
 */
