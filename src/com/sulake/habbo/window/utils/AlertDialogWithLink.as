package com.sulake.habbo.window.utils
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_2125;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class AlertDialogWithLink extends AlertDialog implements _SafeCls_2125
   {
      
      protected var _linkTitle:String = "";
      
      protected var _SafeStr_8362:String = "";
      
      public function AlertDialogWithLink(param1:_SafeCls_63, param2:XML, param3:String, param4:String, param5:String, param6:String, param7:uint, param8:Function)
      {
         super(param1,param2,param3,param4,param7,param8,false);
         this.linkTitle = param5;
         this.linkUrl = param6;
      }
      
      override protected function dialogEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:String = param2.name;
            if("_alert_button_link" === _loc3_)
            {
               HabboWebTools.navigateToURL(_SafeStr_8362,"_empty");
               return;
            }
         }
         super.dialogEventProc(param1,param2);
      }
      
      public function set linkTitle(param1:String) : void
      {
         _linkTitle = param1;
         if(_window)
         {
            _SafeCls_2013(_window.findChildByTag("LINK")).caption = _linkTitle;
         }
      }
      
      public function get linkTitle() : String
      {
         return _linkTitle;
      }
      
      public function set linkUrl(param1:String) : void
      {
         _SafeStr_8362 = param1;
      }
      
      public function get linkUrl() : String
      {
         return _SafeStr_8362;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2125 = "_-zc"
 * @identifier _SafeStr_8362 = "_-Q23"
 */
