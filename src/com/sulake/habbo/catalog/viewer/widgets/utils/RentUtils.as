package com.sulake.habbo.catalog.viewer.widgets.utils
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog._SafeCls_1800;
   
   public class RentUtils
   {
      
      public function RentUtils()
      {
         super();
      }
      
      public static function updateBuyCaption(param1:_SafeCls_1800, param2:_SafeCls_1728) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         param2.caption = param1.isRentOffer ? "${catalog.purchase_confirmation.rent}" : "${catalog.purchase_confirmation.buy}";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 */
