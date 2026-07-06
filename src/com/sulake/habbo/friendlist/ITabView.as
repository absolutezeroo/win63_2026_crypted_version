package com.sulake.habbo.friendlist
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   
   public interface ITabView
   {
      
      function init(param1:HabboFriendList) : void;
      
      function fillFooter(param1:_SafeCls_1828) : void;
      
      function fillList(param1:IItemListWindow) : void;
      
      function getEntryCount() : int;
      
      function tabClicked(param1:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 */
