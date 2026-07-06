package com.sulake.habbo.help
{
   import _SafePkg_2056._SafeCls_2564;
   import _SafePkg_2056._SafeCls_3171;
   import _SafePkg_2056._SafeCls_3835;
   import _SafePkg_1753._SafeCls_1807;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.StringUtil;
   
   public class SanctionInfo implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_1828;
      
      private var _habboHelp:HabboHelp;
      
      public function SanctionInfo(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openWindow(param1:_SafeCls_1807) : void
      {
         var _loc10_:ITextWindow = null;
         var _loc5_:int = 0;
         var _loc2_:ITextWindow = null;
         var _loc7_:String = null;
         var _loc4_:_SafeCls_1728 = null;
         dispose();
         _disposed = false;
         _window = _habboHelp.getXmlWindow("sanction_info") as _SafeCls_1828;
         _window.center();
         _window.procedure = windowEventHandler;
         var _loc3_:_SafeCls_2564 = param1 ? param1.getParser() : null;
         var _loc8_:IItemListWindow = _window.findChildByName("main_contents_list") as IItemListWindow;
         var _loc6_:ITextWindow = _window.findChildByName("sanction_info") as ITextWindow;
         var _loc11_:_SafeCls_1728 = _window.findChildByName("divider");
         if(!_loc8_ || !_loc6_)
         {
            return;
         }
         var _loc9_:Array = buildSanctionDescriptions(_loc3_ ? _loc3_.sanctions : null);
         _loc8_.removeListItems();
         if(_loc9_.length == 0)
         {
            _loc10_ = ITextWindow(_loc6_.clone());
            _loc10_.caption = _habboHelp.localization.getLocalization("settings.help.sanction_information.description");
            _loc10_.height = _loc10_.textHeight + 10;
            _loc8_.addListItem(_loc10_);
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < _loc9_.length)
            {
               _loc2_ = ITextWindow(_loc6_.clone());
               _loc7_ = _loc9_[_loc5_];
               if(_loc5_ > 0)
               {
                  _loc7_ = "\n" + _loc7_ + "\n";
               }
               if(_loc5_ < _loc9_.length - 1)
               {
                  _loc7_ += "\n";
               }
               _loc2_.caption = _loc7_;
               _loc2_.height = _loc2_.textHeight + 10;
               _loc8_.addListItem(_loc2_);
               if(_loc5_ < _loc9_.length - 1 && _loc11_)
               {
                  _loc4_ = _loc11_.clone();
                  _loc8_.addListItem(_loc4_);
               }
               _loc5_++;
            }
         }
         _loc8_.arrangeListItems();
      }
      
      private function buildSanctionDescriptions(param1:Array) : Array
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:Array = [];
         if(!param1 || param1.length == 0)
         {
            return _loc5_;
         }
         for each(var _loc2_ in param1)
         {
            _loc3_ = _loc2_ ? _loc2_._SafeStr_8395 : null;
            if(!StringUtil.isEmpty(_loc3_))
            {
               _loc4_ = [_loc3_];
               if(_loc2_ && _loc2_._SafeStr_10227)
               {
                  appendGradualSanctionDetails(_loc4_,_loc2_);
               }
               _loc5_.push(_loc4_.join("\n"));
            }
         }
         return _loc5_;
      }
      
      private function appendGradualSanctionDetails(param1:Array, param2:_SafeCls_3835) : void
      {
         var _loc3_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc5_:Boolean = param2 && param2._SafeStr_8444 > 0;
         var _loc4_:String = param2 && param2._SafeStr_8778 ? param2._SafeStr_8778.name : "";
         if(!_loc5_ && StringUtil.isEmpty(_loc4_))
         {
            return;
         }
         param1.push("");
         param1.push(_habboHelp.localization.getLocalization("help.sanction.probation.reminder"));
         if(_loc5_)
         {
            _loc3_ = getProbationDaysLeft(param2);
            param1.push(_habboHelp.localization.getLocalization("help.sanction.probation.days.left") + " " + _loc3_);
         }
         if(!StringUtil.isEmpty(_loc4_))
         {
            param1.push("");
            param1.push(getNextSanctionDescription(param2._SafeStr_8778));
            param1.push("");
         }
      }
      
      private function getProbationDaysLeft(param1:_SafeCls_3835) : int
      {
         if(!param1 || param1._SafeStr_8444 <= 0)
         {
            return 0;
         }
         return int(Math.ceil(param1._SafeStr_8444 / 24));
      }
      
      private function getNextSanctionDescription(param1:_SafeCls_3171) : String
      {
         var _loc2_:int = 0;
         if(!param1 || StringUtil.isEmpty(param1.name))
         {
            return "";
         }
         switch(param1.name)
         {
            case "ALERT":
               return _habboHelp.localization.getLocalization("help.sanction.next.alert");
            case "MUTE":
               return _habboHelp.localization.registerParameter("help.sanction.next.mute","hours",param1._SafeStr_8342.toString());
            case "BAN_PERMANENT":
               return _habboHelp.localization.getLocalization("help.sanction.next.permban");
            default:
               if(param1._SafeStr_8342 > 24)
               {
                  _loc2_ = param1._SafeStr_8342 / 24;
                  return _habboHelp.localization.registerParameter("help.sanction.next.ban.days","days",_loc2_.toString());
               }
               return _habboHelp.localization.registerParameter("help.sanction.next.ban","hours",param1._SafeStr_8342.toString());
         }
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK" || !param2)
         {
            return;
         }
         switch(param2.name)
         {
            case "faq_link":
               _habboHelp.openCfhFaq();
               break;
            case "header_button_close":
            case "ok_button":
               dispose();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1807 = "_-XE"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2564 = "_-BO"
 * @identifier _SafeCls_3171 = "_-D2R"
 * @identifier _SafeCls_3835 = "_-Y2"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_8342 = "_-Z2"
 * @identifier _SafeStr_8395 = "_-72l"
 * @identifier _SafeStr_8444 = "_-tA"
 * @identifier _SafeStr_8778 = "_-W2q"
 * @identifier _SafeStr_10227 = "_-41K"
 */
