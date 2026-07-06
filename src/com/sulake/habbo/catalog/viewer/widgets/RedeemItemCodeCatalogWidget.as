package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class RedeemItemCodeCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _SafeStr_6363:_SafeCls_2013;
      
      private var _SafeStr_6171:ITextFieldWindow;
      
      public function RedeemItemCodeCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_6363 != null)
         {
            _SafeStr_6363.removeEventListener("WME_CLICK",onRedeem);
            _SafeStr_6363 = null;
         }
         if(_SafeStr_6171 != null)
         {
            _SafeStr_6171.removeEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
            _SafeStr_6171 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_6363 = _window.findChildByName("redeem") as _SafeCls_2013;
         if(_SafeStr_6363 != null)
         {
            _SafeStr_6363.addEventListener("WME_CLICK",onRedeem);
         }
         _SafeStr_6171 = _window.findChildByName("voucher_code") as ITextFieldWindow;
         if(_SafeStr_6171 != null)
         {
            _SafeStr_6171.addEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
         }
         return true;
      }
      
      private function onRedeem(param1:WindowMouseEvent) : void
      {
         redeem();
      }
      
      private function windowKeyEventProcessor(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
         var _loc3_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc3_.charCode == 13)
         {
            redeem();
         }
      }
      
      private function redeem() : void
      {
         var voucher:String;
         var input:_SafeCls_1728 = _window.findChildByName("voucher_code");
         if(input != null)
         {
            voucher = input.caption;
            if(voucher.length > 0)
            {
               page.viewer.catalog.redeemVoucher(voucher);
               input.caption = "";
            }
            else
            {
               page.viewer.catalog.windowManager.alert("${catalog.voucher.empty.title}","${catalog.voucher.empty.desc}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_6171 = "_-yQ"
 * @identifier _SafeStr_6363 = "_-uk"
 */
