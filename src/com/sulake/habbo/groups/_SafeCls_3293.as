package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_1830;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class _SafeCls_3293
   {
      
      public static const TYPE_REGULAR:int = 0;
      
      public static const TYPE_EXCLUSIVE:int = 1;
      
      public static const _SafeStr_10368:int = 2;
      
      public static const TYPE_LARGE:int = 3;
      
      public static const _SafeStr_10346:int = 4;
      
      public static const RIGHTS_MEMBERS:int = 0;
      
      public static const _SafeStr_11673:int = 1;
      
      private var _SafeStr_4556:GuildSettingsData;
      
      private var _SafeStr_6718:ISelectorWindow;
      
      private var _SafeStr_7593:IRadioButtonWindow;
      
      private var _SafeStr_8445:IRadioButtonWindow;
      
      private var _SafeStr_8484:IRadioButtonWindow;
      
      private var _SafeStr_7932:_SafeCls_1857;
      
      public function _SafeCls_3293()
      {
         super();
      }
      
      public function prepare(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1828 = param1.findChildByName("step_cont_5") as _SafeCls_1828;
         _SafeStr_6718 = _loc2_.findChildByName("group_type_selector") as ISelectorWindow;
         _SafeStr_7593 = _loc2_.findChildByName("rb_type_regular") as IRadioButtonWindow;
         _SafeStr_7593.procedure = onRegularGuildType;
         _SafeStr_8445 = _loc2_.findChildByName("rb_type_exclusive") as IRadioButtonWindow;
         _SafeStr_8445.procedure = onExclusiveGuildType;
         _SafeStr_8484 = _loc2_.findChildByName("rb_type_private") as IRadioButtonWindow;
         _SafeStr_8484.procedure = onPrivateGuildType;
         _SafeStr_7932 = _loc2_.findChildByName("cb_member_rights") as _SafeCls_1857;
         _SafeStr_7932.procedure = onMembersHaveRights;
      }
      
      public function refresh(param1:_SafeCls_1830) : void
      {
         _SafeStr_4556 = new GuildSettingsData(param1);
         switch(_SafeStr_4556.guildType)
         {
            case 0:
               _SafeStr_6718.setSelected(_SafeStr_7593);
               break;
            case 1:
               _SafeStr_6718.setSelected(_SafeStr_8445);
               break;
            case 2:
               _SafeStr_6718.setSelected(_SafeStr_8484);
               break;
            default:
               _SafeStr_6718.setSelected(_SafeStr_7593);
         }
         if(_SafeStr_4556.rightsLevel == 0)
         {
            _SafeStr_7932.select();
         }
         else
         {
            _SafeStr_7932.unselect();
         }
         _SafeStr_6718.invalidate();
      }
      
      private function onRegularGuildType(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_4556.guildType = 0;
         }
      }
      
      private function onExclusiveGuildType(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_4556.guildType = 1;
         }
      }
      
      private function onPrivateGuildType(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_4556.guildType = 2;
         }
      }
      
      private function onMembersHaveRights(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECT")
         {
            _SafeStr_4556.rightsLevel = 0;
         }
         if(param1.type == "WE_UNSELECT")
         {
            _SafeStr_4556.rightsLevel = 1;
         }
      }
      
      public function resetModified() : void
      {
         if(_SafeStr_4556 != null && _SafeStr_4556.isModified)
         {
            _SafeStr_4556.resetModified();
         }
      }
      
      public function get guildType() : int
      {
         return _SafeStr_4556.guildType;
      }
      
      public function get rightsLevel() : int
      {
         return _SafeStr_4556.rightsLevel;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4556 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1830 = "_-U1d"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3293 = "_-a1j"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_6718 = "_-81u"
 * @identifier _SafeStr_7593 = "_-e1i"
 * @identifier _SafeStr_7932 = "_-01K"
 * @identifier _SafeStr_8445 = "_-t1T"
 * @identifier _SafeStr_8484 = "_-B1h"
 * @identifier _SafeStr_10346 = "_-zW"
 * @identifier _SafeStr_10368 = "_-L2k"
 * @identifier _SafeStr_11673 = "_-320"
 */
