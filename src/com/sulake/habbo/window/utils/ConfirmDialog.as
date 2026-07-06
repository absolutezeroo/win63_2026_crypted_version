package com.sulake.habbo.window.utils
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class ConfirmDialog extends AlertDialog implements _SafeCls_1786
   {
      
      public function ConfirmDialog(param1:_SafeCls_63, param2:XML, param3:String, param4:String, param5:uint, param6:Function, param7:Boolean)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override protected function dialogEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1884 = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "_alert_button_ok":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_1884.allocate("WE_OK",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                  }
                  break;
               case "_alert_button_cancel":
               case "header_button_close":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_1884.allocate("WE_CANCEL",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                  }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1884 = "_-VE"
 */
