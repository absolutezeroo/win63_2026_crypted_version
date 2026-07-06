package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.habbo.ui.widget.contextmenu.ButtonMenuView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   import com.sulake.room.object.IRoomObject;
   
   public class FurnitureContextInfoView extends ButtonMenuView
   {
      
      protected var _SafeStr_5216:IRoomObject;
      
      protected var _SafeStr_5263:String;
      
      public function FurnitureContextInfoView(param1:_SafeCls_1870)
      {
         super(param1);
      }
      
      public static function setup(param1:FurnitureContextInfoView, param2:IRoomObject, param3:String = "") : void
      {
         param1._SafeStr_5216 = param2;
         param1._SafeStr_5263 = param3;
         setupContext(param1);
      }
      
      protected function get roomObject() : IRoomObject
      {
         return _SafeStr_5216;
      }
      
      override public function dispose() : void
      {
         _SafeStr_5216 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeStr_5216 = "_-r1l"
 * @identifier _SafeStr_5263 = "_-41i"
 */
