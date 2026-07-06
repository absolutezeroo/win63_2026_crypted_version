package com.sulake.habbo.navigator
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1789._SafeCls_1949;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class GuildInfoCtrl implements _SafeCls_47
   {
      
      private static const GUILD_INFO_NAME:String = "guild_info";
      
      private var _navigator:_SafeCls_94;
      
      private var _groupId:int;
      
      public function GuildInfoCtrl(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
      }
      
      public function dispose() : void
      {
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function refresh(param1:_SafeCls_1828, param2:_SafeCls_2172, param3:Boolean = false) : void
      {
         var _loc5_:_SafeCls_1828 = _SafeCls_1828(param1.findChildByName("guild_info"));
         if(_loc5_ == null)
         {
            _loc5_ = _SafeCls_1828(_navigator.getXmlWindow("guild_info"));
            _loc5_.name = "guild_info";
            param1.addChild(_loc5_);
            _loc5_.addEventListener("WME_CLICK",onGuildInfo);
         }
         if(param2 == null || param2.habboGroupId < 1)
         {
            _loc5_.visible = false;
            return;
         }
         _loc5_.visible = true;
         _navigator.registerParameter("navigator.guildbase","groupName",param2.groupName);
         _loc5_.findChildByName("guild_base_txt").caption = _navigator.getText("navigator.guildbase");
         var _loc4_:_SafeCls_2654 = _SafeCls_2270(param1.findChildByName("guild_badge")).widget as _SafeCls_2654;
         _loc4_.badgeId = param2.groupBadgeCode;
         _loc4_.groupId = param2.habboGroupId;
         _groupId = param2.habboGroupId;
      }
      
      private function onGuildInfo(param1:_SafeCls_1884) : void
      {
         _navigator.send(new _SafeCls_1949(_groupId,true));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2008 = "_-G2K"
 */
