package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   
   public class CheckBoxController extends SelectableController implements _SafeCls_1857
   {
      
      protected static const TEXT_FIELD_NAME:String = "_CAPTION_TEXT";
      
      public function CheckBoxController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function set caption(param1:String) : void
      {
         super.caption = param1;
         var _loc2_:_SafeCls_1728 = getChildByName("_CAPTION_TEXT");
         if(_loc2_ != null)
         {
            _loc2_.caption = caption;
         }
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         if(param1 == this)
         {
            switch(param2.type)
            {
               case "WME_DOWN":
                  if(isSelected)
                  {
                     param2.preventWindowOperation();
                  }
                  break;
               case "WME_UP":
                  if(isSelected)
                  {
                     unselect();
                     break;
                  }
                  select();
            }
         }
         return super.update(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 */
