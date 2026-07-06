package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendbar.view.tabs.ITab;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_1757 extends IUnknown
   {
      
      function get events() : IEventDispatcher;
      
      function set visible(param1:Boolean) : void;
      
      function get visible() : Boolean;
      
      function selectTab(param1:ITab, param2:Boolean) : void;
      
      function deSelect(param1:Boolean) : void;
      
      function getAvatarFaceBitmap(param1:String) : BitmapData;
      
      function getGroupIconBitmap(param1:String) : BitmapData;
      
      function setMessengerIconNotify(param1:Boolean) : void;
      
      function setFriendListIconNotify(param1:Boolean) : void;
      
      function removeMessengerNotifications() : void;
      
      function get friendBarWidth() : int;
      
      function getIconLocation(param1:String) : _SafeCls_1828;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1757 = "_-e1j"
 * @identifier _SafeCls_1828 = "_-K1D"
 */
